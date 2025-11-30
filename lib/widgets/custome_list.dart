import 'package:flutter/material.dart';
import 'package:library_project/models/book_model.dart';
import 'package:library_project/screens/book_details.dart';

class CustomeList extends StatelessWidget {
  CustomeList({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => BookDetails(book: book))),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            child: Image.network(
              book.image,
              errorBuilder: (context, error, stackTrace) => Icon(Icons.book),
            ),
          ),
          title: Text(book.title),
          subtitle: Text(book.author),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("${book.price}\$"),
              SizedBox(width: 15),
              Text("${book.rate}"),
              SizedBox(width: 5),
              Icon(Icons.star, color: Colors.amber),
            ],
          ),
        ),
      ),
    );
  }
}
