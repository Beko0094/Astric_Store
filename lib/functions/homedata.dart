import 'package:zamzami/classes/crud.dart';

class HomeData {
  Crud crud;
  HomeData(this.crud);
  getData() async {
    var res = await crud.postData('https://shop.arafathospital-sd.com', {});
    return res.fold((l) => l, (r) => r);
  }
}
