import 'package:pas_mobile/models/makanan_model.dart';

class KeranjangItem {
  MakananModel makanan;
  int jumlah;

  KeranjangItem({
    required this.makanan,
    this.jumlah = 1,
  });
}
