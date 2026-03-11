import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:joumana/features/Home/view/home.screen.dart';
import 'package:joumana/features/Log%20in/view-model/login.viewmodel.dart';
import 'package:provider/provider.dart';

class loginscreen extends StatelessWidget{
  static const String routName ='loginscreen';
  final key =GlobalKey<FormState>();

  
  @override
  Widget build(BuildContext context) {
    // final LogInProv =Provider.of<loginviewmodel>(context);
    return ChangeNotifierProvider(
      create: (_)=>loginviewmodel(),
      child:
      Scaffold(
        backgroundColor: Color(0xFFEAF6FF),
        body:SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Consumer<loginviewmodel>(
                 builder:( context,LogInProv,child ) {
                   return Align(
                     alignment: Alignment.topCenter,
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       // crossAxisAlignment: CrossAxisAlignment.center,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Image.asset('assets/images/saplogo.png'),
                         SizedBox(height:10 ,),
                         Text("Production Log in ",
                           style: TextStyle(
                               fontSize: 22,
                               fontWeight: FontWeight.bold,
                               color: Colors.blue,

                           ),

                         ),
                         SizedBox(height: 30,),
                         Text('Sap user Name',
                           style: TextStyle(
                             fontSize: 20,
                             color: Colors.blue,
                           ),
                         ),
                         TextFormField(
                             controller: LogInProv.sapusercontroller,
                           decoration: InputDecoration(
                             hintText: 'Enter your SAP user name',
                             filled: true,               // this enables background color
                             fillColor: Colors.white,    // set the background color you want
                             border: OutlineInputBorder(
                               borderRadius: BorderRadius.circular(8), // optional rounded corners
                               borderSide: BorderSide.none,           // removes the default border
                             ),
                           ),
                         ),
                         SizedBox(height: 20,),
                         Text("Password",
                           style: TextStyle(
                             fontSize: 20,
                             color: Colors.blue,
                           ),),
                         TextFormField(
                           controller: LogInProv.passwordcontroller,
                           obscureText: true,
                           decoration: InputDecoration(
                             hintText: 'Enter your Password',
                             filled: true,               // this enables background color
                             fillColor: Colors.white,    // set the background color you want
                             border: OutlineInputBorder(
                               borderRadius: BorderRadius.circular(8), // optional rounded corners
                               borderSide: BorderSide.none,           // removes the default border
                             ),
                           ),
                         ),
                          SizedBox(height:15,),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>homescreen(),
                                  ),
                                );
                              },
                              child:Text('Login',
                                style: TextStyle(
                                    fontSize:18,
                                    fontWeight: FontWeight.bold,
                                color: Colors.blue),
                              ),
                              style:TextButton.styleFrom(
                                backgroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(horizontal: 24,vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),))


                       ],
                     ),
                   );
                 }),
            ))
      ));

  }

}