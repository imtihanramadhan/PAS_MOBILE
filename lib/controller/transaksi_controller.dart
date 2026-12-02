import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_project/model/makanan_model.dart';

class TransaksiController extends GetxController {
  final TextEditingController txtJumlah = TextEditingController();
  late MakananModel makanan;
  final subtotal = 0.obs;
  final ppn = 0.obs;
  final total = 0.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments as MakananModel;
  }

  void hitungTotal() {
    subtotal.value = 0;
    ppn.value = 0;
    total.value = 0;

    final jumlah = int.tryParse(txtJumlah.text);
    if (jumlah == null || jumlah <= 0) {
      Get.snackbar("Error", "Jumlah makanan harus lebih dari 0");
      return;
    }

    final harga = int.parse(makanan.harga.replaceAll(RegExp(r'[^0-9]'), ''));
    subtotal.value = harga * jumlah;
    ppn.value = (subtotal.value * 0.05).round();
    total.value = subtotal.value + ppn.value;
  }

  String formatRupiah(int angka) {
    final nilai = angka.toString();
    return "Rp ${nilai.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}";
  }

  @override
  void onClose() {
    txtJumlah.dispose();
    super.onClose();
  }
}
