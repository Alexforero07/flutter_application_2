import 'package:flutter/material.dart';

class LoginProvider with ChangeNotifier {

  LoginProvider(){
    email.addListener(
      () => print('el valor actual es: ${email.text}')
    );
  }


  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  bool _obscureText = true;

  bool get obscuretext => _obscureText;


  void login() {
    debugPrint('El Email: ${email.text}');
    debugPrint('La Contraseña: ${password.text}');
  }

  set obscuretext(bool value) {
    _obscureText = value;
  }

@override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

}
