import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zamzami/classes/statusrequest.dart';
import 'package:zamzami/contrallers/homepage_contraller.dart';
import 'package:zamzami/src/customepage.dart';
import 'package:zamzami/src/home_page.dart';

class HandelingDataView extends StatelessWidget {
  const HandelingDataView(
      {super.key, required this.statusRequest, required this.widget});
  final StatusRequest statusRequest;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    HomePageContraller contraller=Get.find();
    if (statusRequest == StatusRequest.loading) {
      return Center(
        child: CircularProgressIndicator(color: Theme.of(context).primaryColor,),
      );
    } else if (statusRequest == StatusRequest.offlinefailure) {
      return CustomePage(
        icon: Icons.wifi_off_outlined,
        text: 'No Internet Connection',
        onPressed: () {
contraller.getData();        },
      );
    } else if (statusRequest == StatusRequest.serverfailure) {
      return CustomePage(
        icon: Icons.error_outline_outlined,
        text: 'Server Not Found',
        onPressed: () {
          Get.off(HomePage());
        },
      );
    } else if (statusRequest == StatusRequest.failure) {
      return CustomePage(
        icon: Icons.nearby_error,
        text: 'Opps',
        onPressed: () {
          Get.off(HomePage());
        },
      );
    } else {
      return widget;
    }
  }
}
