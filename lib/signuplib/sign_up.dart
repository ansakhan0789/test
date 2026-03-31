import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/signuplib/graybutton.dart';
import 'package:test/signuplib/textfeild.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 15),
            TextfeildButton(
              text: 'Enter your Email',
              controller: emailController,
            ),
            SizedBox(height: 30),
            TextfeildButton(
              text: 'Enter your Password',
              controller: passwordController,
            ),
            SizedBox(height: 25),
            isLoading==true?CircularProgressIndicator():
            GrayButton(text: 'sign Up',
              onTap: () async {
              isLoading=true;
              setState(() {
                
              });
                await FirebaseAuth.instance.createUserWithEmailAndPassword(
                  email: emailController.text,
                  password: passwordController.text,
                ).then((value){
                  isLoading=false;
                  setState(() {

                  });
                }).onError((error, handleError){
                  isLoading=false;
                  setState(() {

                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('error:$error'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 5),
                    )
                  );
              });
              },
            ),
          ],
        ),
      ),
    );
  }
}
