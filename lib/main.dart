import 'package:flutter/material.dart';
import 'package:joumana/features/Home/view/home.screen.dart';
import 'package:joumana/features/Log%20in/view/login.screen.dart';
import 'package:joumana/features/Onboarding/view-model/onboarding.view-model.dart';
import 'package:joumana/features/Onboarding/view/Onboarding.screen.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
      ChangeNotifierProvider(
         create:(_)=>onboardingviewmodel(),
          child: MyApp())
      );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:OnboardingScreen(),
      routes:{
        OnboardingScreen.routName:(context) => OnboardingScreen(),
        loginscreen.routName:(context)=>loginscreen(),
        homescreen.routName:(context)=>homescreen(),



      }
    );
  }
}

