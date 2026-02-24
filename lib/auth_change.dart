import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_page.dart';
import 'signuppage.dart';

class Authchange extends StatefulWidget {
  const Authchange({super.key});

  @override
  State<Authchange> createState() => _AuthchangeState();
}

class _AuthchangeState extends State<Authchange> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder:(context,snapshot){
      if(snapshot.hasData){
        return HomePage();
      }else{
        return SignUpPage();
      }
    });

  }
}