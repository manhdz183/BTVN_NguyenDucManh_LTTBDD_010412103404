import 'package:flutter/material.dart';
import 'manage_screen.dart';
import 'book_list_screen.dart';
import 'user_screen.dart';
import 'book.dart';
import 'user.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library Management System',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Book> books = [
    Book(title: "Sách 01"),
    Book(title: "Sách 02"),
  ];

  final List<User> users = [
    User("Nguyen Van A"),
    User("Tran Thi B"),
  ];

  int activeUserIndex = 0;
  User get currentUser => users[activeUserIndex];

  @override
  Widget build(BuildContext context) {
    final screens = [
      ManageScreen(
        users: users,
        currentUser: currentUser,
        onUserSelected: (i) {
          setState(() {
            activeUserIndex = i;
          });
        },
        books: books,
        onToggleBorrow: (index, value, user) {
          setState(() {
            books[index].borrowedBy = value ? user.name : null;
          });
        },
        onAddBook: () {
          setState(() {
            books.add(Book(title: "Sách ${books.length + 1}"));
          });
        },
      ),
      BookListScreen(books: books),
      UserScreen(users: users),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Hệ thống Quản lý Thư viện")),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Quản lý"),
          BottomNavigationBarItem(
              icon: Icon(Icons.book), label: "DS Sách"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Nhân viên"),
        ],
      ),
    );
  }
}
