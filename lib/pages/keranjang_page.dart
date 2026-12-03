import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/component/custom_button.dart';
import 'package:pas_mobile/component/custom_textfield.dart';
import 'package:pas_mobile/component/custom_textview.dart';
import 'package:pas_mobile/controllers/keranjang_controller.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final controller = Get.put(KeranjangController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const CustomText(
          text: "Keranjang Saya",
          fontSize: 20,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.listKeranjang.isEmpty) {
          return const Center(
            child: CustomText(
              text: "Keranjang masih kosong",
              fontSize: 16,
              color: Colors.grey,
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.listKeranjang.length,
                itemBuilder: (context, index) {
                  final item = controller.listKeranjang[index];

                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              item.makanan.gambar,
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 70,
                                  height: 70,
                                  color: Colors.blue.shade50,
                                  child: const Icon(
                                    Icons.restaurant,
                                    color: Colors.blue,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Nama & Harga
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: item.makanan.namaMakanan.trim(),
                                  fontSize: 15,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                const SizedBox(height: 4),
                                CustomText(
                                  text: "Rp ${item.makanan.harga}",
                                  fontSize: 14,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () =>
                                    controller.kurangiJumlah(index),
                              ),
                              CustomText(
                                text: "${item.jumlah}",
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  color: Colors.green,
                                ),
                                onPressed: () => controller.tambahJumlah(index),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          myHint: "Kode kupon (HEMAT10 / MAKAN20)",
                          txtcontroller: controller.kuponController,
                        ),
                      ),
                      const SizedBox(width: 10),
                      CustumeButton(
                        text: "Pakai",
                        fontSize: 14,
                        height: 54,
                        backgroundColor: Colors.blue,
                        textColor: Colors.white,
                        onPressed: () {
                          controller.pakaiKupon();
                        },
                      ),
                    ],
                  ),

                  if (controller.kodeKuponAktif.value.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text:
                                "Kupon aktif: ${controller.kodeKuponAktif.value} (${(controller.persenDiskon.value * 100).toInt()}%)",
                            fontSize: 13,
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                          TextButton(
                            onPressed: () => controller.hapusKupon(),
                            child: const Text(
                              "Hapus",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const Divider(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: "Subtotal",
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      CustomText(
                        text:
                            "Rp ${controller.subtotal.value.toStringAsFixed(0)}",
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text:
                            "Diskon (${(controller.persenDiskon.value * 100).toInt()}%)",
                        fontSize: 14,
                        color: Colors.green,
                      ),
                      CustomText(
                        text:
                            "- Rp ${controller.diskon.value.toStringAsFixed(0)}",
                        fontSize: 14,
                        color: Colors.green,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: "PPN (5%)",
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      CustomText(
                        text: "Rp ${controller.ppn.value.toStringAsFixed(0)}",
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: "Total Bayar",
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text:
                            "Rp ${controller.totalBayar.value.toStringAsFixed(0)}",
                        fontSize: 18,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  CustumeButton(
                    text: "Bayar Sekarang",
                    width: double.infinity,
                    height: 50,
                    backgroundColor: Colors.green,
                    textColor: Colors.white,
                    fontSize: 16,
                    onPressed: () {
                      controller.bayarSekarang();
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
