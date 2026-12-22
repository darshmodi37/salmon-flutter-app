import 'package:material_ui/material_ui.dart';

class WikiEditorScreen extends StatelessWidget {
  /// `null` means creating a new page; non-null means editing an existing one.
  final String? id;

  const WikiEditorScreen({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    final isEditing = id != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Page' : 'New Page'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Save'),
          ),
        ],
      ),
      body: const Center(child: Text('Editor will appear here')),
    );
  }
}
