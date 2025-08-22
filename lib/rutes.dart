import 'package:flutter/material.dart';
import 'package:zamzami/src/home_page.dart';
import 'package:zamzami/src/onboarding/onbording_page.dart';


 final String onboardingPage='/';
 final String homePage='onboardingPage';

Map<String, Widget Function(BuildContext)> routes ={
  onboardingPage:(context)=>OnBoardingPage(),
  homePage:(context)=>HomePage(),

};