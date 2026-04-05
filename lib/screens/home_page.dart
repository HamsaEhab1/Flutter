import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/books_provider.dart';
import '../widgets/book_item.dart';
import 'search_screen.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchScreen()),
            );
          },
          icon: Icon(Icons.search,color: Colors.white,),
        ),
        title: const Text(
          "Book Store",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Consumer<BooksProvider>(
        builder: (context, pro, child) {
          final books = pro.books?.books;
          if (books == null) {
            pro.getBooks();
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final onebook = books[index];
                return BookItem(book: onebook);
              },
            );
          }
        },
      ),
    );
  }
}
