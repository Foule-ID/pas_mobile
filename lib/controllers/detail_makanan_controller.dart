import 'package:get/get.dart';
import 'package:pas_mobile/models/makanan_model.dart';
import 'package:pas_mobile/controllers/keranjang_controller.dart';
import 'package:flutter/material.dart';


class DetailMakananController extends GetxController {

    late MakananModel makanan;

    final jumlahController = TextEditingController();
    var subtotal = 0.0.obs;
    var ppn = 0.0.obs;
    var totalBayar = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    makanan = arguments['makanan'] ?? MakananModel(
      namaMakanan: '',
      harga: '',
      review: '',
      detail: '',
      gambar: '',
    );
  }
  
  void hitungTransaksi(){
    int jumlah = int.tryParse(jumlahController.text) ?? 0;

    if(jumlah <= 0){
      Get.snackbar("Peringatan", "jumlah pembelian minimal 1");
      return;
    }

    double hargaSatuan = double.tryParse(makanan.harga.replaceAll('.', '')) ?? 0.0;

    subtotal.value = hargaSatuan * jumlah;
    ppn.value = subtotal.value * 0.05;
    totalBayar.value = subtotal.value + ppn.value;
  }

  void tambahKeKeranjang() {
    int jumlah = int.tryParse(jumlahController.text) ?? 1;
    final keranjangController = Get.put(KeranjangController());
    keranjangController.tambahKeKeranjang(makanan, jumlah: jumlah);
  }

}