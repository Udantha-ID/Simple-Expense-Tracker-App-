import 'package:flutter/material.dart';
import 'package:technical_app/screans/home.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  
  get passWordController => null;
  get emailController => null;


  setState(Null Function() param0) {
    throw UnimplementedError();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image:AssetImage('assets/person.png',),
              height: 100,),
              SizedBox(height: 40,),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(
                  )
                ),
              ),
              SizedBox(height: 20,),
              TextField(
                controller: passWordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border:   OutlineInputBorder()
                ),
                obscureText: true,
              ),
              SizedBox(height: 20,),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScrean()),
                  );
                },
                child: Text("Login"),
              ),
            ],
          ),
      ),
    );
  }
}