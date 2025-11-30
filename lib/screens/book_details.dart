import 'package:flutter/material.dart';
import 'package:library_project/models/book_model.dart';

class BookDetails extends StatelessWidget {
   BookDetails({super.key, required this.book});
 final Book book;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  centerTitle: true,
  title: Text("Book Details"),
  backgroundColor: Colors.teal,
  foregroundColor: Colors.white,
),
body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CircleAvatar(
        radius: 50,
        child: Image.network(book.image , errorBuilder: (context, error, stackTrace) => Icon(Icons.book , size: 50,),),
       
      ),
      SizedBox(height: 30,),
     Padding(
      padding: EdgeInsets.all(20),
       child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Title : ${book.title}"),
              Text("Description : ${book.description}"),
              Text("Author : ${book.title}"),
             Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Price : ${book.price}\$"),
                SizedBox(width: 100,),
                Text("Rate : ${book.rate}"),
                    SizedBox(width: 10,),
                Icon(Icons.star , color: Colors.amber,)
              ],
             )
            ],
          ),
        ),
       ),
     )
    ],
  ),
),
    );
  }
}