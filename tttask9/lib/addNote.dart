
import 'package:flutter/material.dart';
import 'db.dart';

class AddNoteTab extends StatefulWidget {
  final VoidCallback onSaved;
  const AddNoteTab({super.key, required this.onSaved});

  @override
  State<AddNoteTab> createState() => _AddNoteTabState();
}

class _AddNoteTabState extends State<AddNoteTab> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;



  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    await NotesDb.instance.insertNote(
      Note(
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
      ),
    );

    _titleController.clear();
    _contentController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved')),
      );


    widget.onSaved();


    setState(() => _saving = false);

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _contentController,
              decoration: const InputDecoration(labelText: 'Content'),
              maxLines: 4,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Content is required'
                  : null,
            ),
            const SizedBox(height: 24),
            Center(
              child: FilledButton.tonal(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22)),
                ),
                child: _saving
                    ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Save Note'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}