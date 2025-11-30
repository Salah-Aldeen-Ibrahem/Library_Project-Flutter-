import 'package:flutter/material.dart';
import 'package:library_project/models/book_model.dart';
import 'package:library_project/services/book_service.dart';

class BookProvider extends ChangeNotifier {
  BookModel ? bookModel;
  Future<void> getBooks()async{
    bookModel = await BookService.getBooks();
    notifyListeners();
  }
    BookSearch ? bookSearch;
  Future<void> getBySerarch(String name)async{
    bookSearch = await BookService.getBooksBySearch(name);
    notifyListeners();
  }
}