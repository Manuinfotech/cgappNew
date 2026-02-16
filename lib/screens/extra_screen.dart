import 'package:flutter/material.dart';

class ExtraScreen extends StatelessWidget {
  const ExtraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ListTile(
            leading: Icon(Icons.notifications_active, color: Colors.blue),
            title: Text("New College Added"),
            subtitle: Text("Check out the new engineering college in Boston."),
            trailing: Text("2m ago"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Application Update"),
            subtitle: Text("Your application to City Commerce College has been viewed."),
            trailing: Text("1h ago"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.warning, color: Colors.orange),
            title: Text("Deadline Alert"),
            subtitle: Text("Application deadline for State University is tomorrow."),
            trailing: Text("1d ago"),
          ),
        ],
      ),
    );
  }
}
