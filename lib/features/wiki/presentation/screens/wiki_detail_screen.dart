import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:salmon_flutter_app/core/constants/app_routes.dart';

class WikiDetailScreen extends StatelessWidget {
  final String id;

  const WikiDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wiki Page'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit page',
            onPressed: () => context.push(AppRoutes.wikiEditPath(id)),
          ),
        ],
      ),
      body: Center(child: Text('Content for page $id')),
    );
  }
}
