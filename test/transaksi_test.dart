import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:pas_project/model/makanan_model.dart';
import 'package:pas_project/pages/transaksi_pembelian.dart';

void main() {
  testWidgets('menghitung subtotal, PPN, dan total pembayaran', (
    WidgetTester tester,
  ) async {
    final makanan = MakananModel(
      nama: "Nasi Goreng Spesial",
      harga: "Rp25.000",
      deskripsi: "Nasi goreng bumbu rempah.",
      gambar: "",
      kategori: "Makanan Utama",
      rating: 4,
    );

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: "/",
        getPages: [
          GetPage(
            name: "/",
            page: () => Scaffold(
              body: ElevatedButton(
                onPressed: () => Get.toNamed("/transaksi", arguments: makanan),
                child: const Text("Pilih makanan"),
              ),
            ),
          ),
          GetPage(name: "/transaksi", page: () => TransaksiPembelian()),
        ],
      ),
    );

    await tester.tap(find.text("Pilih makanan"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), "2");
    await tester.tap(find.text("Bayar"));
    await tester.pump();

    expect(find.text("Subtotal: Rp 50.000"), findsOneWidget);
    expect(find.text("PPN (5%): Rp 2.500"), findsOneWidget);
    expect(find.text("Total Bayar: Rp 52.500"), findsOneWidget);
  });
}
