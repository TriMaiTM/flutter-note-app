import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';

class NoteEditScreen extends StatefulWidget {
  final String? noteId;
  const NoteEditScreen({Key? key, this.noteId}) : super(key: key);

  @override
  State<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends State<NoteEditScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final provider = Provider.of<NoteProvider>(context, listen: false);
      if (widget.noteId != null) {
        final note = provider.getById(widget.noteId!);
        if (note != null) {
          _titleController.text = note.title;
          _contentController.text = note.content;
        }
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _save() {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (widget.noteId == null) {
      // create
      if (title.isEmpty && content.isEmpty) {
        // ignore empty note
        Navigator.of(context).pop();
        return;
      }
      provider.addNote(title, content);
    } else {
      provider.updateNote(widget.noteId!, title, content);
    }
    Navigator.of(context).pop();
  }

  void _delete() async {
    if (widget.noteId == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Xóa ghi chú'),
        content: const Text('Bạn có muốn xóa ghi chú này?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(c).pop(false), child: const Text('Hủy')),
          TextButton(onPressed: () => Navigator.of(c).pop(true), child: const Text('Xóa')),
        ],
      ),
    );
    if (confirm == true) {
      Provider.of<NoteProvider>(context, listen: false).deleteNote(widget.noteId!);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.noteId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Sửa ghi chú' : 'Tạo ghi chú'),
        actions: [
          if (isEditing)
            IconButton(
              onPressed: _delete,
              icon: const Icon(Icons.delete),
            ),
          IconButton(
            onPressed: _save,
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'Tiêu đề',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const Divider(),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: const InputDecoration(
                  hintText: 'Viết ghi chú ở đây...',
                  border: InputBorder.none,
                ),
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}