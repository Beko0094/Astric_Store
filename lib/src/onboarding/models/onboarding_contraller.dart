import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zamzami/src/home_page.dart';
import 'package:zamzami/src/onboarding/models/onboarding_list.dart';

class OnboardingContraller extends GetxController {
  int currentPage = 0;
  late PageController pageController;

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

  onPageChanged(int index) {
    currentPage = index;
    update();
  }

  next() {
    if (currentPage >= OnBoardinList.length - 1) {
      Get.offAll(HomePage());
    }
    currentPage++;
    pageController.animateToPage(currentPage,
        duration: Duration(milliseconds: 900), curve: Curves.easeInOut);
    update();
  }
}
