import 'package:dio/dio.dart';

import '../models/books_model.dart';

class BooksServices {
  static Dio dio = Dio();
  static Future<Books> getBooks() async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return Books.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception("dio related error: ${dioError.message}");
    } catch (otherError) {
      throw Exception("other related error: ${otherError.toString()}");
    }
  }

  static Future<Books> getBooksByTitle(String title) async {
    try {
      Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title");
      return Books.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception("dio related error: ${dioError.message}");
    } catch (otherError) {
      throw Exception("other related error: ${otherError.toString()}");
    }
  }
}
