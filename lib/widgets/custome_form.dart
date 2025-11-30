import 'package:flutter/material.dart';

class CustomeForm extends StatelessWidget {
   CustomeForm({super.key, required this.name, required this.controller, required this.ocurse, this.validation, required this.icon});
 final String name;
 final TextEditingController controller;
 final bool ocurse;
 final IconData icon;
 final String? Function(String?)? validation;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
   validator: validation ,
   controller: controller,
   obscureText: ocurse,
   decoration: InputDecoration(
    hintText: name,
    suffixIcon: Icon(icon),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
   ),
    );
  }
}