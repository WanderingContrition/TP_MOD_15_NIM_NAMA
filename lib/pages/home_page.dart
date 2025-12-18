import 'package:flutter/material.dart';
import '../services/watch_controller.dart';
import '../services/auth_service.dart';
import '../models/watch_item.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // IS: User has successfully logged in but watch list UI not yet rendered
    // FS: Watch list UI rendered with CRUD functionality available

    final WatchController controller = WatchController();
    final AuthService authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Watch List"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // IS: User currently authenticated
              // FS: User logged out and redirected to LoginPage

              await authService.logout();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              }
            },
          ),
        ],
      ),
      body: StreamBuilder<List<WatchItem>>(
        stream: controller.streamWatchList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No watch list yet"));
          }

          final List<WatchItem> items = snapshot.data!;

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final WatchItem item = items[index];

              return ListTile(
                title: Text(item.title),
                subtitle: Text("${item.genre} • ${item.status}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () =>
                          _showEditDialog(context, controller, item),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => controller.deleteWatch(item.id),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, controller),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context, WatchController controller) {
    // IS: No add dialog displayed
    // FS: User inputs new movie and data stored in Firestore

    final TextEditingController titleCtrl = TextEditingController();
    final TextEditingController genreCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: "Movie Title"),
            ),
            TextField(
              controller: genreCtrl,
              decoration: const InputDecoration(labelText: "Genre"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                controller.addWatch(
                  titleCtrl.text.trim(),
                  genreCtrl.text.trim(),
                );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    WatchController controller,
    WatchItem item,
  ) {
    // IS: Watch item displayed with old values
    // FS: Watch item updated with new values in Firestore

    final TextEditingController titleCtrl = TextEditingController(
      text: item.title,
    );
    final TextEditingController genreCtrl = TextEditingController(
      text: item.genre,
    );
    String status = item.status;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQueryData.fromView(
                WidgetsBinding.instance.platformDispatcher.views.first,
              ).viewInsets.bottom +
              16,
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: "Movie Title"),
            ),
            TextField(
              controller: genreCtrl,
              decoration: const InputDecoration(labelText: "Genre"),
            ),
            DropdownButtonFormField<String>(
              value: status,
              decoration: const InputDecoration(labelText: "Status"),
              items: const [
                DropdownMenuItem(value: "Watching", child: Text("Watching")),
                DropdownMenuItem(value: "Completed", child: Text("Completed")),
              ],
              onChanged: (value) {
                status = value!;
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                controller.updateWatch(
                  item.id,
                  titleCtrl.text.trim(),
                  genreCtrl.text.trim(),
                  status,
                );
                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
