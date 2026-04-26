import 'package:flutter/material.dart';

class NoteCard extends StatelessWidget {
  final Map<String, dynamic> note;
  final Function onDelete;
  final Function onTap;
final List<Color> noteColors;
  const NoteCard({
    super.key,
    required this.note,
    required this.onDelete,
    required this.onTap,
    required this.noteColors,
  });

  @override
  Widget build(BuildContext context) {
    final colorIndex=note['color'] as int ;
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: noteColors[colorIndex],
          borderRadius: BorderRadius.circular(12),
        

      ),
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            note['date'],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.grey,
               ),
               maxLines: 1,
               overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height:8,),
          Expanded(
            child: Text(
              note['description'],
              style: const TextStyle(
                color: Colors.black26,
                height: 1.5,
                
            ) ,
           
            overflow: TextOverflow.fade,
            ),
            
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => onDelete(note['id']),
                icon: const Icon(
                  Icons.delete_outline,
                  color: Color.fromARGB(255, 45, 42, 42),
                  size: 20,
                ),
              ),
            ],
          )
        ],
        )
      ),

    );
  }
}