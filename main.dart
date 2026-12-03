import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';
import 'dart:io';

void main(){
var jalan = true;
int nomor = 1;


//List<Map> katalog = []; //ga pake ini lagi
List<Produk> katalog = [];


//tambah produk
tambahproduk(){
  print('\==========================');
  print('-- Tambah Produk --');
  print('==========================');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  print('==========================');
  stdout.write('Pilih Produk (1/2): ');
  int pilihtambah = int.parse(stdin.readLineSync()!);

  switch (pilihtambah) {
    case 1:
      var produkbaru = Produksususteril();

      stdout.write('Nama Produk Susu Steril : ');
      var namas = stdin.readLineSync();

      stdout.write('Harga Produk Susu Steril : ');
      double hargas = double.parse(stdin.readLineSync()!);

      stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng) : ');
      int pilihs = int.parse(stdin.readLineSync()!);
      if (pilihs == 1){
        produkbaru.setkemasan='Kaca';
      } else if (pilihs == 2){
        produkbaru.setkemasan='Kaleng';
      } else {
        produkbaru.setkemasan='';
      }

      stdout.write('Apakah ada Diskon (ya/tidak) : ');
      var diskons = stdin.readLineSync()?.toLowerCase();
      if (diskons == 'ya'){
        stdout.write('Berapa persen diskon ? (tanpa %): ');
        int jdiskon = int.parse(stdin.readLineSync()!);
        if (jdiskon > 0){
        produkbaru.sethargadiskon = produkbaru.hargaDiskon(jdiskon, hargas);
      }
      } 

      produkbaru.setid = nomor;
      produkbaru.setnama=namas;
      produkbaru.setharga=hargas;
      katalog.add(produkbaru);
      
      break;
    case 2:
      var produkbaru2 = Produksusuuht();
      stdout.write('Nama Produk Susu UHT : ');
      var namau = stdin.readLineSync();
      stdout.write('Harga Produk Susu UHT : ');
      double hargau = double.parse(stdin.readLineSync()!);
      stdout.write('Rasa Produk Susu UHT : ');
      var rasau = stdin.readLineSync();

      produkbaru2.setid = nomor;
      produkbaru2.setnama=namau;
      produkbaru2.setharga=hargau;
      produkbaru2.setrasa=rasau;
      katalog.add(produkbaru2);
      break;
  }
  nomor++;
//cara 1 lewat setter getter (karena atribut private)
// var produkbaru = Produksususteril();
// produkbaru.setid=1;
// produkbaru.setnama='Susu Beruang';
// produkbaru.setharga=10000.0; //karena double
// produkbaru.setkemasan='Kaca';

//cara 2 lewat constructor
// var produkbaru2 = Produksusuuht(id: 2, nama: 'Susu Diamond', harga: 12000.0, rasa: 'Coklat'); 
//wajib ada .0 karena tipe double

//untuk tambahkan ke katalog
// print(katalog.length); //untuk cek jumlah data
}


//lihat produk
lihatproduk(){
print('\==========================');
print('-- Lihat Produk --');
print('==========================');
    var nomor = 1;
    if (katalog.length == 0) { //cek apakah katalog kosong
      print('Katalog masih kosong');
    } else {
      for (var element in katalog) {
        if (element is Produksususteril) {
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak ada Diskon'}',
          );
        } else if (element is Produksusuuht) {
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
          );
        }
        nomor++;
      }
    }
}


//hapus produk
hapusproduk(){
lihatproduk(); //tampilkan produk dulu (terpaksa, karena lebih mudah untuk menampilkan via function)
    if (katalog.length > 0) {
      stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
      var input = int.parse(stdin.readLineSync()!);
      var posisi = -1;
      var produkterpilih; 
      for (var i = 0; i < katalog.length; i++) { //looping untuk mencari posisi produk yang mau dihapus
        if (katalog[i].getid == input) {
          produkterpilih = katalog[i];
          posisi = i;
          break;
        }
      }

      if (posisi == -1) { //jika posisi tetap -1, berarti produk tidak ditemukan
        print('Produk tidak ada dalam list');
      } else {
        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ',
        );
        var verifinput = stdin.readLineSync()!; 
        if (verifinput == 'ya') {
          katalog.removeAt(posisi); //hapus produk dari list
          print('Produk berhasil dihapus');
        } else {
          print('Produk tidak jadi dihapus');
        }
      }
    }
}


//tampilan menu
while(jalan=true){
print('\==========================');
print('--Supermarket Apa Adanya--');
print('==========================');
print('1. Tambah Produk');
print('2. Lihat Produk');
print('3. Hapus Produk');
print('==========================');
stdout.write('Pilih Menu (1/2/3): ');
int pilihan = int.parse(stdin.readLineSync()!);
 switch(pilihan) {
      case 1 :
      tambahproduk();
      case 2 :
      lihatproduk();
      case 3 :
      hapusproduk();
 }
}
}