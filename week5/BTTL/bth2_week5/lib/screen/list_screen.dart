import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLazy = ModalRoute.of(context)!.settings.arguments as bool;
    const int itemCount = 1000000;

    return Scaffold(
      appBar: AppBar(
        title: Text(isLazy ? 'LazyColumn' : 'Column'),
      ),
      body: isLazy
          ? ListView.builder(
              itemCount: itemCount,
              itemBuilder: (context, index) {
                return ListItem(index: index);
              },
            )
          : SingleChildScrollView(
              child: Column(
                children: List.generate(
                  itemCount,
                  (index) => ListItem(index: index),
                ),
              ),
            ),
    );
  }
}

class ListItem extends StatelessWidget {
  final int index;
  const ListItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Text('${index + 1}'),
        title: const Text('The only way to do great work'),
        subtitle: const Text('is to love what you do'),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
