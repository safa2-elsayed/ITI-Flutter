import 'package:flutter/material.dart';
import 'db.dart';

class NotesList extends StatelessWidget {
  final Future<List<Note>> notesFuture;
  final Function(int) onDelete;

  const NotesList({super.key, required this.notesFuture, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Note>>(
      future: notesFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final notes = snapshot.data!;
        if (notes.isEmpty) return const Center(child: Text('No notes yet'));

        return ListView.builder(
          itemCount: notes.length,
          itemBuilder: (_, i) => Card(
            child: ListTile(
              title: Text(notes[i].title),
              subtitle: Text(notes[i].content),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => onDelete(notes[i].id!),
              ),
            ),
          ),
        );
      },
    );
  }
}
