import 'package:flutter/material.dart';
import 'package:library_project/providers/user_provider.dart';
import 'package:library_project/screens/homescreen.dart';
import 'package:library_project/widgets/custome_form.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatelessWidget {
   Loginscreen({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final keyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
     var userprov = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Login"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Form(
            key: keyForm,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               
                CustomeForm(
                  name: "Email",
                  controller: emailController,
                  ocurse: false,
                  icon: Icons.email,
                  validation: (val) {
                    if (val!.isEmpty) {
                      return "This Field is Required";
                    } else if (!val.contains("@gmail.com")) {
                      return "Right the Email correct";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                CustomeForm(
                  name: "Password",
                  controller: passwordController,
                  ocurse: true,
                  icon: Icons.lock,
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "This Field is Required";
                    } else if (value.length < 6) {
                      return "Password should be more than 6 char";
                    }
                    return null;
                  },
                ),
              
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    if (keyForm.currentState!.validate()) {
                      await userprov.login(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                      if (userprov.loginModel!.status == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(userprov.loginModel!.message),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Homescreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(userprov.loginModel!.message),
                            duration: Duration(seconds: 2),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("If you don't have a account go to"),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("SignUp"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}