class LoginModel{
  final String message;
  final bool status;
  final  User? user;

  LoginModel({required this.message, required this.status, required this.user});
  factory LoginModel.fromJson(Map<String ,dynamic> json){
    return LoginModel(message: json["message"], status: json["statusCode"], user: User.fromJson(json["user"] ?? {}));
  }
}
class SuignUpModel{
   final String message;
  final bool status;

  SuignUpModel({required this.message, required this.status});
   factory SuignUpModel.fromJson(Map<String ,dynamic> json){
    return SuignUpModel(message: json["message"], status: json["statusCode"]);
  }
}
class User{
 final String ?name;
final String?  email;
 final String? phone;

  User({required this.name, required this.email, required this.phone});
  factory User.fromJson(Map<String , dynamic> json){
    return User(name: json["name"], email: json["email"], phone: json["phoneNumber"]);
  }
}