import 'package:flutter/cupertino.dart';

class loginviewmodel extends ChangeNotifier{
  final sapusercontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  void login(){
    final String sapuser = sapusercontroller.text;
    final String password = passwordcontroller.text;
    if(sapuser.isEmpty || password.isEmpty){
      print('Please enter your sap user name and password');
      return;
    }
    notifyListeners();

  }
}