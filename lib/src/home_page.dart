import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:zamzami/contrallers/homepage_contraller.dart';
import 'package:zamzami/functions/handelingdataview.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageContraller contraller = Get.find();
    return Scaffold(
        body: SafeArea(
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, i) => contraller.handlePop(context),
        child: GetBuilder<HomePageContraller>(
          builder: (contraller) => HandelingDataView(
              statusRequest: contraller.statusRequest,
              widget: WebViewWidget(
                controller: contraller.webController,
              )),
        ),
      ),
    ));
  }
}
