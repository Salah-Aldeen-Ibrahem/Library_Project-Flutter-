class BookModel {
  final List<Book> books;

  BookModel({required this.books});
  factory BookModel.fromJson(List json) {
    List<Book> temp = json.map<Book>((bo) {
      return Book(
        title: bo["title"],
        description: bo["description"],
        author: bo["author"],
        image: bo["imageUrl"],
        price: bo["price"],
        rate: bo["rate"],
      );
    }).toList();
    return BookModel(books: temp);
  }
}
class BookSearch{
  final List<Book> ?books;

  BookSearch({required this.books});
  factory BookSearch.fromJson(List json) {
    List<Book> temp = json.map<Book>((bo) {
      return Book(
        title: bo["title"],
        description: bo["description"],
        author: bo["author"],
        image: bo["imageUrl"],
        price: bo["price"],
        rate: bo["rate"],
      );
    }).toList();
    return BookSearch(books: temp);
  }
}

class Book {
  final String title;
  final String description;
  final String author;
  final String image;
  final num price;
  final num rate;

  Book({
    required this.title,
    required this.description,
    required this.author,
    required this.image,
    required this.price,
    required this.rate,
  });
}
