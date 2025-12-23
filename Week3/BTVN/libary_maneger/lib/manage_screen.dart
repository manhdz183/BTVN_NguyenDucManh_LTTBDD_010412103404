import 'package:flutter/material.dart';
import 'book.dart';
import 'user.dart';

class ManageScreen extends StatefulWidget {
  final List<User> users;
  final User currentUser;
  final ValueChanged<int> onUserSelected;
  final List<Book> books;
  final void Function(int index, bool value, User user) onToggleBorrow;
  final VoidCallback onAddBook;

  const ManageScreen({
    super.key,
    required this.users,
    required this.currentUser,
    required this.onUserSelected,
    required this.books,
    required this.onToggleBorrow,
    required this.onAddBook,
  });

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentUser.name);
  }

  @override
  void didUpdateWidget(covariant ManageScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentUser.name != widget.currentUser.name) {
      _nameController.text = widget.currentUser.name;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final availableCount = widget.books.where((b) => b.borrowedBy == null).length;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Nhân viên"),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  readOnly: true,
                  controller: _nameController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () async {
                  int temp = widget.users.indexOf(widget.currentUser);
                  final result = await showDialog<int>(
                    context: context,
                    builder: (context) {
                      int selected = temp;
                      return StatefulBuilder(builder: (context, setStateDialog) {
                        return AlertDialog(
                          title: const Text('Chọn nhân viên'),
                          content: SizedBox(
                            width: double.maxFinite,
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: widget.users.asMap().entries.map((e) {
                                  return RadioListTile<int>(
                                    value: e.key,
                                    // ignore: deprecated_member_use
                                    groupValue: selected,
                                    title: Text(e.value.name),
                                    // ignore: deprecated_member_use
                                    onChanged: (v) => setStateDialog(() => selected = v!),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
                            TextButton(onPressed: () => Navigator.pop(context, selected), child: const Text('Chọn')),
                          ],
                        );
                      });
                    },
                  );
                  if (result != null) {
                    widget.onUserSelected(result);
                    _nameController.text = widget.users[result].name;
                    final available = widget.books.where((b) => b.borrowedBy == null).length;
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Chuyển sang ${widget.users[result].name}. Số sách còn: $available')));
                  }
                },
                child: const Text('Đổi'),
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text('Số sách còn: $availableCount', style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          const Text("Danh sách sách"),
          const SizedBox(height: 8),

          // container with rounded background
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView(
                children: widget.books.asMap().entries.map((entry) {
                  final index = entry.key;
                  final book = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0,2))],
                    ),
                    child: CheckboxListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      title: Text(book.title),
                      value: book.isBorrowed,
                      onChanged: (value) {
                        widget.onToggleBorrow(index, value!, widget.currentUser);
                      },
                      activeColor: Colors.red,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: widget.onAddBook,
              style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: const Text("Thêm"),
            ),
          )
        ],
      ),
    );
  }
}
