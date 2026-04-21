import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
               // Navigator.of(context).push(
                 // MaterialPageRoute(builder: (context) => LoginScreen()),
                Navigator.of(context).pushNamed("/login");
                //Navigator.of(context).pushReplacement();
              },
              child: Text('iniciar Sesion'),
            ),
            SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed("/register");
              },
              child: Text('registar'))
          ],
        ),
      ),  
    );
  }
}