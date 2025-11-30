import 'package:flutter/material.dart';
import 'package:library_project/models/user_model.dart';
import 'package:library_project/services/user_service.dart';

class UserProvider extends ChangeNotifier {
  SuignUpModel ? suignUpModel;
  LoginModel ? loginModel;
  Future<void>signup({required String name , required String email , required String password , required String phone})async{
    suignUpModel = await UserService.signup(name: name, email: email, password: password, phone: phone);
  }
  Future<void>login({ required String email , required String password })async{
    loginModel = await UserService.login(email: email, password: password);
  }
}