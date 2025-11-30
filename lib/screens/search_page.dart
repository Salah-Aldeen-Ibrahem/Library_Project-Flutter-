import 'package:flutter/material.dart';
import 'package:library_project/models/book_model.dart';
import 'package:library_project/providers/book_provider.dart';
import 'package:library_project/widgets/custome_list.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
   SearchPage({super.key});
 final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   appBar: AppBar(
    foregroundColor: Colors.white,
    backgroundColor: Colors.teal,
    title: Text("Search Page"),
    centerTitle: true,
   ),
   body: Center(
     child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText:"Search",
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder()
            ),
          ),
        ),
        Consumer<BookProvider>(builder: (context, value, child) {
          var books = value.bookSearch?.books;
        
            value.getBySerarch(searchController.text);
            if(value.bookSearch != null){
              return Expanded(
                child: Card(
                child: Expanded(
                  child: ListView.builder(itemCount: books!.length ,itemBuilder: (context, index) {
                    return CustomeList(book: books[index]);
                  },),
                ),
                            ),
              );
            
            
          }
          else{
            return Text("Write Something");
          }
        },)
      ],
     ),
   )
    );
  }
}