import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';

import '../views/customer_page.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  var loading = false.obs;

  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please enter username and password");
      return;
    }

    loading.value = true;
    try {
      final success = await AuthService.login(username, password, 1); // comId = 1
      if (success) {
        // Navigate to customer page
        Get.off(() => CustomerPage());
      }
    } catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      loading.value = false;
    }
  }
}
