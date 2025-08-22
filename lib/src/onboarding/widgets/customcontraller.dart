import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:zamzami/src/onboarding/models/onboarding_contraller.dart';
import 'package:zamzami/src/onboarding/models/onboarding_list.dart';



class CustomContraller extends StatelessWidget {
  const CustomContraller({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingContraller>(builder: (contraller)=>Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          OnBoardinList.length,
          (i) => AnimatedContainer(
            margin: EdgeInsets.all(3),
            duration: Duration(milliseconds: 900),
            height: 10,
            width: contraller.currentPage==i?20:10,
            decoration: BoxDecoration(
                color:contraller.currentPage==i? Colors.black:Colors.grey,
                borderRadius: BorderRadius.circular(5)),
          ),
        ),
      ],
    )
    );
  }
}
