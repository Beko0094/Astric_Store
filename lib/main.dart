import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:zamzami/classes/initialbinding.dart';
import 'package:zamzami/rutes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: Color(0xff328D12)),
      routes: routes,
      initialRoute: onboardingPage,
      initialBinding: InitialBinding(),
    );
  }
}
