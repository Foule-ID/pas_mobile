import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/models/keranjang_model.dart';
import 'package:pas_mobile/models/makanan_model.dart';

class KeranjangController extends GetxController {
  var listKeranjang = <KeranjangItem>[].obs;

  final kuponController = TextEditingController();
  var kodeKuponAktif = "".obs;
  var persenDiskon = 0.0.obs;

  var subtotal = 0.0.obs;
  var diskon = 0.0.obs;
  var ppn = 0.0.obs;
  var totalBayar = 0.0.obs;

  int get totalItem {
    int total = 0;
    for (var item in listKeranjang) {
      total += item.jumlah;
    }
    return total;
  }

  void tambahKeKeranjang(MakananModel makanan, {int jumlah = 1}) {
    if (jumlah <= 0) {
      Get.snackbar("Peringatan", "Jumlah minimal 1");
      return;
    }

    int index = listKeranjang.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );

    if (index != -1) {
      listKeranjang[index].jumlah += jumlah;
    } else {
      listKeranjang.add(KeranjangItem(makanan: makanan, jumlah: jumlah));
    }

    listKeranjang.refresh();
    hitungTotal();
    Get.snackbar("Berhasil", "${makanan.namaMakanan.trim()} ($jumlah) masuk keranjang");
  }

  void tambahJumlah(int index) {
    listKeranjang[index].jumlah++;
    listKeranjang.refresh();
    hitungTotal();
  }

  void kurangiJumlah(int index) {
    if (listKeranjang[index].jumlah > 1) {
      listKeranjang[index].jumlah--;
    } else {
      listKeranjang.removeAt(index);
    }
    listKeranjang.refresh();
    hitungTotal();
  }

  void hapusItem(int index) {
    listKeranjang.removeAt(index);
    hitungTotal();
  }

  void pakaiKupon() {
    String kode = kuponController.text.trim().toUpperCase();

    if (kode.isEmpty) {
      Get.snackbar("Peringatan", "Masukkan kode kupon terlebih dahulu");
      return;
    }

    if (kode == "HEMAT10") {
      persenDiskon.value = 0.10;
      kodeKuponAktif.value = kode;
      Get.snackbar("Kupon Dipakai", "Diskon 10% berhasil diterapkan");
    } else if (kode == "MAKAN20") {
      persenDiskon.value = 0.20;
      kodeKuponAktif.value = kode;
      Get.snackbar("Kupon Dipakai", "Diskon 20% berhasil diterapkan");
    } else {
      Get.snackbar("Kupon Salah", "Gunakan kode HEMAT10 atau MAKAN20");
      return;
    }

    hitungTotal();
  }

  void hapusKupon() {
    persenDiskon.value = 0.0;
    kodeKuponAktif.value = "";
    kuponController.clear();
    hitungTotal();
  }

  void hitungTotal() {
    double total = 0.0;

    for (var item in listKeranjang) {
      double hargaSatuan =
          double.tryParse(item.makanan.harga.replaceAll('.', '')) ?? 0.0;
      total += hargaSatuan * item.jumlah;
    }

    subtotal.value = total;
    diskon.value = subtotal.value * persenDiskon.value;

    double setelahDiskon = subtotal.value - diskon.value;
    ppn.value = setelahDiskon * 0.05;
    totalBayar.value = setelahDiskon + ppn.value;
  }

  void bayarSekarang() {
    if (listKeranjang.isEmpty) {
      Get.snackbar("Keranjang Kosong", "Pilih makanan dulu sebelum bayar");
      return;
    }

    Get.snackbar(
      "Pesanan Berhasil",
      "Total dibayar: Rp ${totalBayar.value.toStringAsFixed(0)}",
    );

    listKeranjang.clear();
    hapusKupon();
    hitungTotal();
  }
}
