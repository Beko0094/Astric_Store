import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:zamzami/src/onboarding/models/onboarding_contraller.dart';
import 'package:zamzami/src/onboarding/models/onboarding_list.dart';

class CustomSlider extends StatelessWidget {
  const CustomSlider({super.key});
  @override
  Widget build(BuildContext context) {
    OnboardingContraller contraller = Get.find();

    return PageView.builder(
        controller: contraller.pageController,
        onPageChanged: (val) {
          contraller.onPageChanged(val);
        },
        itemCount: OnBoardinList.length,
        itemBuilder: (context, i) {
          return Column(
            children: [
              SizedBox(
                height: 100,
              ),
              Text(
                OnBoardinList[i].title,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              SizedBox(
                height: 60,
              ),
              Image.asset(
                OnBoardinList[i].image.toString(),
                fit: BoxFit.fill,
              ),
              SizedBox(
                height: 80,
              ),

              // Text(
              // OnBoardinList[i].body,
              // style: TextStyle(fontSize: 20, color: Colors.white),
              // textAlign: TextAlign.center,
              // ),
            ],
          );
        });
  }
}
