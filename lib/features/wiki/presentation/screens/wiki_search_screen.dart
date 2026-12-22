import 'package:material_ui/material_ui.dart';

class WikiSearchScreen extends StatelessWidget {
  const WikiSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Center(child: Text('Search results will appear here')),
    );
  }
}
