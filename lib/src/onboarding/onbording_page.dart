import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:zamzami/constant/appcolors.dart';
import 'package:zamzami/src/onboarding/models/onboarding_contraller.dart';
import 'package:zamzami/src/onboarding/widgets/customcontraller.dart';
import 'package:zamzami/src/onboarding/widgets/customebutton.dart';
import 'package:zamzami/src/onboarding/widgets/customslider.dart';


class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingContraller());
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
       
        child: Column(
          children: [
           
            Expanded(
              flex: 3,
                child:CustomSlider()
            ),
            Expanded(
              flex: 0,
              child: Column(
                children: [
                  CustomContraller(),
                  SizedBox(
                    height: 50,
                  ),
                  CustomButtton(),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
