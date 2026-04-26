import 'package:flutter/material.dart';
import 'package:flutter_application_1/database/notes_database.dart';
import 'note_dialog.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, dynamic>> notes = [];

  final List<Color> noteColors = [
    Color(0xFFF3E5F5),
    Color(0xFFD1C4E9),
    Color(0xFFFFCDD2),
    Color(0xFFC8E6C9),
    Color(0xFFFFE0B2),
    Color(0xFFCFD8DC),
  ];

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    final data = await NotesDatabase.instance.getNotes();
    setState(() => notes = data);
  }

  void showNoteDialog({
    int? id,
    String? title,
    String? description,
    int colorIndex = 0,
  }) {
    showDialog(
      context: context,
      builder: (_) => NoteDialog(
        noteId: id,
        title: title,
        description: description,
        colorIndex: colorIndex,
        noteColors: noteColors,
        onNoteSaved:
            (newTitle, newDesc, newColor, currentDate) async {
          if (id == null) {
            await NotesDatabase.instance.addNote(
              newTitle,
              newDesc,
              currentDate,
              newColor,
            );
          } else {
            await NotesDatabase.instance.updateNote(
              id,
              newTitle,
              newDesc,
              currentDate,
              newColor,
            );
          }
          fetchNotes();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showNoteDialog(),
        child: const Icon(Icons.add),
      ),
      body: notes.isEmpty
          ? const Center(child: Text('No notes yet'))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              itemCount: notes.length,
              itemBuilder: (context, i) {
                final note = notes[i];

                return Card(
                  color: noteColors[note['color'] ?? 0],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                note['title'] ?? '',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Color.fromARGB(255, 186, 212, 94)),
                              onPressed: () async {
                                await NotesDatabase.instance
                                    .deleteNote(note['id']);
                                fetchNotes();
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // DESCRIPTION
                        Expanded(
                          child: Text(
                            note['description'] ?? '',
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // DATE
                        Text(
                          note['date'] ?? '',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}