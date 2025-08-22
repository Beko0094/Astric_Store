import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zamzami/classes/statusrequest.dart';
import 'package:zamzami/contrallers/homepage_contraller.dart';

class NetworkContraller extends GetxController {
  final Connectivity _connectivity = Connectivity();
  HomePageContraller homePageContraller=Get.find();

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectionState);
  }

  void _updateConnectionState(List<ConnectivityResult> connectivityResult)   async{
    if (connectivityResult[0] == ConnectivityResult.none) {
      Get.rawSnackbar(
          messageText: Text('No internet cnnection'),
          backgroundColor: Colors.red,
          isDismissible: false,
          duration: Duration(days: 1),
          margin: EdgeInsets.zero,
          icon: Icon(
            Icons.wifi_off_outlined,
            color: Colors.white,
          ),
          snackStyle: SnackStyle.GROUNDED);
          homePageContraller.statusRequest=StatusRequest.offlinefailure;
          homePageContraller.update();
    } else {
      if (Get.isSnackbarOpen) {
        Get.closeCurrentSnackbar();
        Get.rawSnackbar(
            messageText: Text('the internet cnnection is back'),
            backgroundColor: Colors.green,
            isDismissible: false,
            duration: Duration(seconds: 3), 
            margin: EdgeInsets.zero,
            icon: Icon(
              Icons.wifi_outlined,
              color: Colors.white,
            ),
            snackStyle: SnackStyle.GROUNDED);
        await  homePageContraller.getData();
          
      }
    }
  }
}
