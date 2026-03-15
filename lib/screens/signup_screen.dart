import 'package:flutter/material.dart';
import 'package:library_project/providers/user_provider.dart';
import 'package:library_project/screens/loginscreen.dart';
import 'package:library_project/widgets/custome_form.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final keyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var userprov = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Sign Up"),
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
                  name: "Name",
                  controller: nameController,
                  ocurse: false,
                  icon: Icons.person,
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "This Field is Required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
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
                SizedBox(height: 20),
                CustomeForm(
                  name: "Phone Number",
                  controller: phoneController,
                  ocurse: false,
                  icon: Icons.person,
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "This Field is Required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    if (keyForm.currentState!.validate()) {
                      await userprov.signup(
                        name: nameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                        phone: phoneController.text,
                      );
                      if (userprov.suignUpModel!.status == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(userprov.suignUpModel!.message),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Loginscreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(userprov.suignUpModel!.message),
                            duration: Duration(seconds: 2),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: Text("SignUp"),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("If you Already have a account go to"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Loginscreen(),
                          ),
                        );
                      },
                      child: Text("Login"),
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
