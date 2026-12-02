import 'package:flutter/material.dart';
import 'package:pas_project/routes.dart';
import 'package:get/get.dart';
import 'package:pas_project/model/login_model.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  // Deklarasi TextEditingController
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  var isLoading = false.obs;

  var loginModel = Rxn<LoginModels>();

  // Method Login
  void login() async {
    if (txtUsername.text.toString().isEmpty ||
        txtPassword.text.toString().isEmpty) {
      Get.snackbar(
        "Error",
        "Username dan password harus terisi",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      try {
        isLoading.value = true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");

        final response = await http.post(
          url,
          body: {
            "username": txtUsername.text.toString(),
            "password": txtPassword.text.toString(),
          },
        );

        isLoading.value = false;
        if (response.statusCode == 200) {
          loginModel.value = loginModelsFromJson(response.body);

          if (loginModel.value?.status == true) {
            Get.snackbar("berhasil", loginModel.value!.message.toString());
            Get.offNamed(Routes.mainMenu);
          } else {
            Get.snackbar("gagal", loginModel.value!.message.toString());
          }
        } else {
          Get.snackbar("gagal", "cek internet connection");
        }
      } catch (e) {
        isLoading.value = false;
        print(e.toString());
        Get.snackbar("Error", e.toString());
      }
    }
  }
}
