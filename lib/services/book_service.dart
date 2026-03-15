import 'package:dio/dio.dart';
import 'package:library_project/models/book_model.dart';

class BookService {
  static Dio dio = Dio();
  static Future<BookModel> getBooks()async{
    try{
 Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
    return BookModel.fromJson(response.data);
    }
    on DioException catch(e){
      throw Exception(e.message);
    }
    catch(e){
      throw Exception(e);
    }
   
  }
  static Future<BookSearch?> getBooksBySearch(String name)async{
    try{
 Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$name");
 if(response.statusCode == 200){
   return BookSearch.fromJson(response.data);
 }
 else{
 return null;
 }

    }
    on DioException {
      return null;
    }
    catch(e){
     return null;
    }
   
  }
}