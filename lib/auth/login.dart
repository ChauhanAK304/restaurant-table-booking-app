import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../screens/home.dart';
import 'signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  login() async {
    await auth.login(email.text.trim(), password.text.trim());
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('My Table',style: TextStyle(fontSize: 30),)),),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 25,top:110,right: 25 ),
        child:
        Container(

           decoration: BoxDecoration(
          color: Colors.blue, 
          borderRadius: BorderRadius.circular(30),
        ),
          height: 500,
          width: 600,

          child: Padding(
            padding: const EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Column(

                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Log In",
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold,color: Colors.black),
                  ),
                  const SizedBox(height: 50)
                  ,TextField(
                    style: const TextStyle(color: Colors.black,fontSize: 20),
                    controller: email,
                    decoration: const InputDecoration( filled: true,
                        fillColor: Colors.white,border: OutlineInputBorder(borderRadius:
                    BorderRadius.all(Radius.circular(30))) ,hintText: "Email",hintStyle:
                    TextStyle(color: Colors.black,fontSize: 20)),
                  ),
                  const SizedBox(height: 15,),
                  TextField(
                    style: const TextStyle(color: Colors.black,fontSize: 20),
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration( filled: true,
                        fillColor: Colors.white,border: OutlineInputBorder(borderRadius:
                    BorderRadius.all(Radius.circular(30))),hintText:  "Password",hintStyle: TextStyle(color: Colors.black,fontSize: 20)),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(child: ElevatedButton(onPressed: login, child: const Text("Login",style: TextStyle(fontSize: 25),))),
                  const SizedBox(height: 30,),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SignupScreen()),
                      );
                    },

                    child: const Text("Create Account",style: TextStyle(color: Colors.black,fontSize: 25),),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
