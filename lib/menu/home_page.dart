import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/routes.dart';
import 'package:pas_mobile/controllers/list_makanan_controller.dart';
import 'package:pas_mobile/controllers/keranjang_controller.dart';
import 'package:pas_mobile/component/custom_makanan.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListMakananController());
  final keranjangController = Get.put(KeranjangController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text(
          "List Makanan",
          style: TextStyle(fontWeight: FontWeight.bold),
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

      body: controller.dataMakanan.isEmpty
          ? const Center(
              child: Text(
                "Belum ada makanan",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.dataMakanan.length,

              itemBuilder: (context, index) {
                final makanan = controller.dataMakanan[index];

              return CustumeMakananCard(
                  makanan: makanan,

                  onTap: () {
                    Get.toNamed(Routes.detail_makanan, arguments: {'makanan': makanan});
                  },
                );
              },
            ),
    );
  }
  }