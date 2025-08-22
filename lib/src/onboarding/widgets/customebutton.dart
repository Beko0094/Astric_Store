import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zamzami/src/onboarding/models/onboarding_contraller.dart';


class CustomButtton extends StatelessWidget {
  const CustomButtton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
     OnboardingContraller contraller = Get.find();
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.black),
      child: MaterialButton(
        
        onPressed: () {
          contraller.next();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Next',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                )),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
