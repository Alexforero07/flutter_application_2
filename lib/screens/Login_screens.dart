import 'package:flutter/material.dart';
import 'package:flutter_application_2/providers/Login_provider.dart';
import 'package:provider/provider.dart';


class LoginScreen extends StatefulWidget { 

  const LoginScreen._();

  static Widget init(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(),
      builder: (_, _) => LoginScreen._()
    );
  }

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  //bool obscureText = true;

  @override
  Widget build(BuildContext context){

final provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: Center (
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png',width:120, height: 120),
            Text('Login' , style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            Form(
              key: _formKey,
              child: Column(
              children: [
                TextFormField(
                  decoration:InputDecoration(
                    hintText: 'example@gmail.com',
                    hintStyle: TextStyle(
                      color:Colors.red
                    ),
                    label: Row(
                      children: [
                        Text('correo'),
                      ],
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                  cursorColor: Colors.blue,
                  keyboardType: TextInputType.emailAddress,
                  validator: (String? value) => value!.isEmpty ? 'Por favor ingresa tu correo' : null,
                    controller: provider.email,
                ),
                  SizedBox(height: 20,),
                TextFormField(
                  obscureText: provider.obscuretext,
                  decoration:InputDecoration(
                    suffixIcon:GestureDetector(onTap: () => setState(() {
                      provider.obscuretext = !provider.obscuretext;
                    }), child: Icon(provider.obscuretext ? Icons.visibility : Icons.visibility_off)),
                    hintText: '**********',
                    hintStyle: TextStyle(
                      color:const Color.fromARGB(255, 54, 155, 244)
                    ),
                    label: Row(
                      children: [
                        Text('contraseña'),
                      ],
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                  cursorColor: Colors.blue,
                  keyboardType: TextInputType.text,
                  validator: (String? value) => value!.length < 8 ? 'La contraseña debe tener al menos 8 caracteres' : null,
                    controller: provider.password,
                ),
                SizedBox(height: 30,),
                ElevatedButton(onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print('Formulario válido');
                      provider.login();
                      Navigator.of( context).restorablePushNamedAndRemoveUntil("/home",(_)=> false, arguments: "hola que tal");
                    }
                }, child: Text('Iniciar sesion')),

                GestureDetector( 
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(Icons.arrow_back),
                ),

              ],
            ))
          ],
        ),
      ),
    );
  }
}