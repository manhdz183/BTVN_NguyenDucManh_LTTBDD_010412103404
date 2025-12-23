import 'package:flutter/material.dart';
import 'user.dart';

class UserScreen extends StatelessWidget {
  final List<User> users;

  const UserScreen({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: users.map((user) {
        return Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(user.name),
          ),
        );
      }).toList(),
    );
  }
}
