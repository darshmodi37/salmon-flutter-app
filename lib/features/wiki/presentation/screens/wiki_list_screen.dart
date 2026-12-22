import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:salmon_flutter_app/core/constants/app_routes.dart';

class WikiListScreen extends StatelessWidget {
  const WikiListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Browse')),
      body: const Center(child: Text('Wiki pages will appear here')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.wikiNew),
        tooltip: 'New page',
        child: const Icon(Icons.add),
      ),
    );
  }
}
