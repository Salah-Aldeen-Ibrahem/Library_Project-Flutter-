import 'package:flutter/material.dart';
import 'package:library_project/providers/book_provider.dart';
import 'package:library_project/providers/user_provider.dart';
import 'package:library_project/screens/search_page.dart';
import 'package:library_project/widgets/custome_list.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
       var userprov = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(userprov.loginModel!.user!.name!),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchPage()));}, icon: Icon(Icons.search))
        ],
      ),
      body: Consumer<BookProvider>(builder: (context, value, child) {
        var books  = value.bookModel?.books;
        if(value.bookModel == null){
          value.getBooks();
          return Center(child: CircularProgressIndicator(),);
        }
        else{
          return Padding(
            padding: const EdgeInsets.all(10  ),
            child: ListView.builder( itemCount: books!.length,itemBuilder: (context, index) {
              return CustomeList(book: books[index]);
            },),
          );
        }
      }),
    );
  }
}