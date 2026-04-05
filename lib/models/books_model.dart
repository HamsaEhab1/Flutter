class BookModel {
  final String title;
  final String image;
  final num rating;
  final num price;
  final String author;
  final String description;
  BookModel({
    required this.title,
    required this.image,
    required this.rating,
    required this.price,
    required this.author,
    required this.description,
  });
}

class Books {
  final List<BookModel> books;

  Books({required this.books});

  factory Books.fromJson(List json) {
    List<BookModel> tempList = json.map<BookModel>((book) {
      return BookModel(
        title: book["title"],
        image: book["imageUrl"],
        rating: book["rate"],
        price: book["price"],
        author: book["author"],
        description: book["description"],
      );
    }).toList();
    return Books(books: tempList);
  }
}
