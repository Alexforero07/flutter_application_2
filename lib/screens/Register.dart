import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Register'),
            OutlinedButton(onPressed: () => Navigator.of(context).pop(),
              child: Icon(Icons.arrow_back)
            )
          ],
        ),
      ),
    );
  }
}