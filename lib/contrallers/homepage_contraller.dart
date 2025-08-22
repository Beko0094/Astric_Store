import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:zamzami/classes/statusrequest.dart';
import 'package:zamzami/functions/handledata.dart';

import 'package:zamzami/functions/homedata.dart';

class HomePageContraller extends GetxController {
  late final WebViewController webController;
  DateTime timeBackPressed = DateTime.now();
  HomeData homeData = HomeData(Get.find());
  late StatusRequest statusRequest;
  var loadingPercentage = 0;
  @override
  void dispose() {
    // webController.clearCache();
    // WebViewCookieManager().clearCookies();
    super.dispose();
  }

  @override
  onInit() async {
    webController = WebViewController()
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) {
          loadingPercentage = 0;
        },
        onProgress: (progress) {
          loadingPercentage = progress;
        },
        onPageFinished: (url) {
          loadingPercentage = 100;
        },
        // onWebResourceError: (e){
        //   print('errorrrrrrrrrrr$e');
        // },
        onHttpError: (e) {
          print('errorrrrrrrrrrr$e');
        },
        // Add from here...
        onNavigationRequest: (navigation) {
          // final host = Uri.parse(navigation.url).host;
          // if (host.contains('youtube.com')) {

          //   return NavigationDecision.prevent;
          // }
          return NavigationDecision.navigate;
        },
      ))
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse('https://shop.arafathospital-sd.com'),
        // 'https://astricerp.com'
      );
    await getData();
    super.onInit();
  }

  ///
  ///

  ///
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var responce = await homeData.getData();
    statusRequest = handleData(responce);

    // if (statusRequest == StatusRequest.success) {
    //   update();
    // }

    update();
  }

  ///
  ///
  Future<bool> handlePop(BuildContext context) async {
    final difference = DateTime.now().difference(timeBackPressed);
    final isExitWarning = difference >= Duration(seconds: 2);
    timeBackPressed = DateTime.now();

    if (isExitWarning) {
      if (await webController.canGoBack()) {
        await webController.goBack();
      } else {
        Fluttertoast.showToast(msg: "Press back agin to exit", fontSize: 15);
      }
      return false;
    } else {
      Fluttertoast.cancel();
      if (Platform.isAndroid) {
        SystemNavigator.pop();
      } else if (Platform.isIOS) {
        exit(0);
      }
      return true;
    }
  }
}
