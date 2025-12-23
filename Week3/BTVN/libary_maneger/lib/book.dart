class Book {
  String title;
  String? borrowedBy; // null when available

  Book({required this.title, this.borrowedBy});

  bool get isBorrowed => borrowedBy != null;
} 
  