import 'package:flutter/cupertino.dart';
import 'package:joumana/features/Onboarding/model/onboarding.model.dart';

class onboardingviewmodel extends ChangeNotifier{
  final List<onboardingPage>pages =[
    onboardingPage(
        title:'Welcome',
        description:'Pharco Corporation is a leading pharmaceutical company dedicated to improving healthcare and innovation worldwide.',
        imagePath: "assets/images/onboarding.jpeg"),
    onboardingPage(
        title:'Welcome',
        description:"Discover our wide range of medicines, research initiatives, and commitment to quality and safety.",
        imagePath:"assets/images/onboarding.jpeg"),
    onboardingPage(
        title:'Get Started',
        description:'Join us in our mission to enhance lives and bring better healthcare solutions to everyone.',
        imagePath: "assets/images/onboarding.jpeg")

  ];
  int currentPage =0;
  void next(){
    if(currentPage<pages.length-1){
      currentPage++;
      notifyListeners();
    }
  }
  void skip(){
    if(currentPage!=pages.length-1){
      notifyListeners();
    }
  }
  void changePage(int index){
    currentPage=index;
    notifyListeners();
  }
}