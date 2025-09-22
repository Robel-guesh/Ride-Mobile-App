import 'package:get/get.dart';

class TokenController extends GetxController {
  var token = ''.obs;

  void setToken(String newToken) {
    token.value = newToken;
  }
}
