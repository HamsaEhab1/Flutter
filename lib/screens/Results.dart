import 'package:flutter/material.dart';
import 'package:library_code_modification/providers/books_provider.dart';
import 'package:library_code_modification/widgets/book_item.dart';
import 'package:provider/provider.dart';

class Results extends StatelessWidget {
  const Results({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:  Consumer<BooksProvider>(
              builder: (context, value, child) {
                final books = value.searchResults?.books;
                if (books == null) {
                  return const Center();
                } else if (books.isEmpty) {
                  return Text("Start Searching ");
                } else {
                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemBuilder: (context, index) =>
                          BookItem(book: books[index]),
                      itemCount: books.length,
                    ),
                  );
                }
              },
            ),
    );
  }
}

//C:\Users\hamsa.ehab\Downloads\library_code_modification-master