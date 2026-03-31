import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/utills/compoennets/blueButton.dart';
import 'package:test/utills/compoennets/textformfeild.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            TextfieldButton(text: 'Enter your email',controller:emailController ,),
            SizedBox(height: 20),
            TextfieldButton(text: 'Enter your Password',controller: passwordController,),
            SizedBox(height: 20,),
            isLoading == true
                ? CircularProgressIndicator()
                : Bluebutton(text: 'Sign in',onTap: ()async
                {
                  isLoading = true;
                  setState(() {});
                  await FirebaseAuth.instance
                      .signInWithEmailAndPassword(
                    email: emailController.text,
                    password: passwordController.text,
                  )
                      .then((value) {
                    isLoading = false;
                    emailController.clear();
                    passwordController.clear();
                    setState(() {});
                  })
                      .onError((error, handleError) {
                    isLoading = false;
                    print("Error:$error");

                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Error: $error"),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 10),
                      ),
                    );
                  });
                },),
          ],
        ),
      ),
    );
  }
}
