import 'package:flutter/cupertino.dart';

import '../models/books_model.dart';
import '../services/books_services.dart';

class BooksProvider extends ChangeNotifier {
  Books? books;
  Books? searchResults;

  Future<void> getBooks() async {
    books = await BooksServices.getBooks();
    notifyListeners();
  }

  Future<void> bookSearch(String title) async {
    searchResults = await BooksServices.getBooksByTitle(title);
    notifyListeners();
  }
}
