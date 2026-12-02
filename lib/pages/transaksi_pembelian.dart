import 'package:flutter/material.dart';
import 'package:pas_project/controller/transaksi_controller.dart';
import 'package:get/get.dart';

class TransaksiPembelian extends StatelessWidget {
  TransaksiPembelian({super.key});

  final TransaksiController controller = Get.put(TransaksiController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaksi Pembelian")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                controller.makanan.gambar,
                width: double.infinity,
                height: 210,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 210,
                  color: Colors.grey.shade200,
                  child: const Center(child: Icon(Icons.fastfood, size: 48)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              controller.makanan.nama,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(controller.makanan.deskripsi),
            const SizedBox(height: 8),
            Text(
              controller.makanan.harga,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller.txtJumlah,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah makanan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.hitungTotal,
                child: const Text("Bayar"),
              ),
            ),
            Obx(
              () => controller.subtotal.value == 0
                  ? const SizedBox.shrink()
                  : Card(
                      margin: const EdgeInsets.only(top: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Subtotal: ${controller.formatRupiah(controller.subtotal.value)}",
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "PPN (5%): ${controller.formatRupiah(controller.ppn.value)}",
                            ),
                            const Divider(),
                            Text(
                              "Total Bayar: ${controller.formatRupiah(controller.total.value)}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
