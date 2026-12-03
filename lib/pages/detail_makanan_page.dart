import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/component/custom_button.dart';
import 'package:pas_mobile/component/custom_textview.dart';
import 'package:pas_mobile/component/custom_detail_item.dart';
import 'package:pas_mobile/controllers/detail_makanan_controller.dart';
import 'package:pas_mobile/controllers/keranjang_controller.dart';
import 'package:pas_mobile/component/custom_textfield.dart';
import 'package:pas_mobile/routes.dart';

class DetailMakananPage extends StatelessWidget {

  const DetailMakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailMakananController());
    final keranjangController = Get.put(KeranjangController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const CustomText(
          text: "Detail Makanan",
          fontSize: 20,
          color: Colors.black,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          Obx(() => TextButton.icon(
                onPressed: () {
                  Get.toNamed(Routes.keranjang);
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.blue),
                label: Text(
                  "${keranjangController.totalItem}",
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  controller.makanan.gambar,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 220,
                      color: Colors.blue.shade50,
                      child: const Icon(
                        Icons.restaurant,
                        size: 55,
                        color: Colors.blue,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              CustumeDetailItem(
                label: "Nama Makanan",
                value: controller.makanan.namaMakanan,
                valueFontSize: 22,
              ),

              CustumeDetailItem(
                label: "Harga",
                value: "Rp ${controller.makanan.harga}",
                valueColor: Colors.blue,
                valueFontSize: 20,
              ),

              CustumeDetailItem(label: "Review Makanan", value: controller.makanan.review),

              CustumeDetailItem(label: "Detail Makanan", value: controller.makanan.detail),

              const Divider(height: 30),

              CustomTextField(
                myHint: "Masukkan Jumlah Makanan (contoh: 2)",
                txtcontroller: controller.jumlahController,
              ),
              const SizedBox(height: 16), 

              CustumeButton(
                text: "bayar",
                width: double.infinity,
                height: 52,
                borderRadius: 12,
                backgroundColor: Colors.green,
                textColor: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                onPressed: () {
                  controller.hitungTransaksi();
                },
              ),

              const SizedBox(height: 12),

              CustumeButton(
                text: "Tambah ke Keranjang",
                width: double.infinity,
                height: 52,
                borderRadius: 12,
                backgroundColor: Colors.orange,
                textColor: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                onPressed: () {
                  controller.tambahKeKeranjang();
                },
              ),

              const SizedBox(height: 16),

              Obx(() => Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomText(
                      text: "Rincian Pembayaran",
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 8),
                    CustomText(
                      text: "Subtotal : Rp ${controller.subtotal.value.toStringAsFixed(0)}",
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      text: "PPN (5%) : Rp ${controller.ppn.value.toStringAsFixed(0)}",
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    const Divider(),
                    CustomText(
                      text: "Total Bayar : Rp ${controller.totalBayar.value.toStringAsFixed(0)}",
                      fontSize: 18,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              )),

              const SizedBox(height: 16),

              CustumeButton(
                text: "Kembali ke List",
                width: double.infinity,
                height: 52,
                borderRadius: 12,
                backgroundColor: Colors.blue,
                textColor: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
