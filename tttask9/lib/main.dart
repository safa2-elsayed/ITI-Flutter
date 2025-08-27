import 'package:flutter/material.dart';
import 'db.dart';
import 'addNote.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const NotesHome(),
    );
  }
}

class NotesHome extends StatefulWidget {
  const NotesHome({super.key});

  @override
  State<NotesHome> createState() => _NotesHomeState();
}

class _NotesHomeState extends State<NotesHome>
    with SingleTickerProviderStateMixin {
  late Future<List<Note>> _notesFuture;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _reloadNotes();
    _tabController = TabController(length: 2, vsync: this);
  }


  void _reloadNotes() {
    setState(() {
      _notesFuture = NotesDb.instance.getAllNotes();
    });
  }

  Future<void> _delete(int id) async {
    await NotesDb.instance.deleteNote(id);
    _reloadNotes();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Deleted')));

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes App'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.list), text: 'All Notes'),
            Tab(icon: Icon(Icons.add), text: 'Add Note'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          FutureBuilder<List<Note>>(
            future: _notesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final notes = snapshot.data ?? [];
              if (notes.isEmpty) {
                return const Center(child: Text('No notes yet'));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: notes.length,
                itemBuilder: (context, i) {
                  final n = notes[i];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      title: Text(n.title,
                          style:
                          const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(n.content),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _delete(n.id!),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          AddNoteTab(
            onSaved: () {
              _reloadNotes();
              _tabController.animateTo(0);
            },
          ),
        ],
      ),
    );
  }
}