import 'package:flutter/material.dart';
import 'package:library_code_modification/screens/Results.dart';
import 'package:provider/provider.dart';

import '../providers/books_provider.dart';
import '../widgets/book_item.dart';

class SearchScreen extends StatelessWidget {
  TextEditingController word=TextEditingController();
   SearchScreen({super.key});
   
  @override
  Widget build(BuildContext context) {
    var provider= Provider.of<BooksProvider>(context);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Search Screen")),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SearchBar(
                leading: Icon(Icons.search),
                hintText: "Search.....",
                controller: word,
               
              ),
            ),
            
            ElevatedButton(onPressed: ()async{
            await provider.bookSearch(word.text);
                Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Results()),
                      );
            }, child: Text("Search"))
          ],
        ),
      ),
    );
  }
}
