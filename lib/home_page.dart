import 'package:example_firebase/signuppage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    FirebaseAuth _auth = FirebaseAuth.instance;
    return
    //   Scaffold(
    //   appBar: AppBar(actions: [IconButton(onPressed: ()async{
    //     FirebaseAuth auth=await FirebaseAuth.instance;
    //     await auth.signOut();
    //   }, icon: Icon(Icons.logout),),],),
    //
    //   // appBar: AppBar(
    //   //   leading: Icon(Icons.arrow_back
    //   //   ),
    //   //   title: Center(child: Text('Home Page')),
    //   //   actions: [
    //   //     Icon(Icons.logout),
    //   //   ],
    //   // ),
    //   body: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     mainAxisAlignment: MainAxisAlignment.start,
    //     children: [
    //
    //     Text('  Welcome to Thub',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
    //       Text('${FirebaseAuth.instance.currentUser!.email}'),
    //      SizedBox(height: 10,),
    //      Text('${FirebaseAuth.instance.currentUser!.phoneNumber}'),
    //       SizedBox(height: 10,),
    //       Text('${FirebaseAuth.instance.currentUser}'),
    //
    //     ],
    //   ),
    // );
      Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(onPressed: () async{
              FirebaseAuth auth= await FirebaseAuth.instance;
              await auth.signOut();
            }, icon: Icon(Icons.logout))
          ],
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Text("Welcome to Firebase",style: TextStyle(fontSize: 20)),),
            SizedBox(
              height: 10,
            ),
            Text("${_auth.currentUser!.email}",style: TextStyle(fontSize: 20),),
            SizedBox(
              height: 10,
            ),
            Text("${_auth.currentUser!.uid}",style: TextStyle(fontSize: 20),),
            SizedBox(
              height: 10,
            ),
            Text("${_auth.currentUser!.emailVerified}",style: TextStyle(fontSize: 20),),
            SizedBox(
              height: 10,
            ),
            // Text("${_auth.currentUser}",style: TextStyle(fontSize: 32),)
          ],
        ),
      );
  }
}



