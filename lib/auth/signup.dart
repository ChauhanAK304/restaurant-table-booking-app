import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../screens/home.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final password = TextEditingController();
    final auth = AuthService();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("My Table",style: TextStyle(fontSize: 25),)),
      body: Padding(
        padding: const EdgeInsets.only(right:25 ,left:25 ,top:110 ),
        child: Container(
          height: 400,
          width: 350,
          decoration: BoxDecoration(color: Colors.blue,borderRadius: BorderRadius.circular(30)),

          child: Padding(
            padding: const EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sign Up', style: TextStyle(fontSize: 40,color:
                  Colors.black,fontWeight: FontWeight.bold),),
                  const SizedBox(height: 30,)

                  ,TextField(
                    style: const TextStyle(color: Colors.black,fontSize: 20),
                    controller: email,
                    decoration: const InputDecoration(filled: true, fillColor: Colors.white,border:
                    OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
                        hintText:  "Email",hintStyle: TextStyle(fontSize: 20,color: Colors.black)),
                  ),
                  const SizedBox(height: 20,),
                  TextField(
                    style: const TextStyle(color: Colors.black,fontSize: 20),
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(filled: true, fillColor: Colors.white,border:
                    OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
                        hintText: "Password",hintStyle: TextStyle(fontSize: 20,color: Colors.black)),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () async {
                      await auth.signup(email.text.trim(), password.text.trim());
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    },
                    child: const Text("Register",style: TextStyle(fontSize: 25),),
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
