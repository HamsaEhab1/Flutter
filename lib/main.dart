import 'package:flutter/material.dart';
import 'package:library_code_modification/providers/books_provider.dart';
import 'package:library_code_modification/providers/registeration_provider.dart';
import 'package:library_code_modification/screens/login.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return
     MultiProvider(
       providers: [
        ChangeNotifierProvider(create: (context) => BooksProvider(),),
        ChangeNotifierProvider(create: (context) => RegistrationProvider(),)
       ],
       child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Book Store',
          home: LoginScreen(),
        ),
     );
  }
}

