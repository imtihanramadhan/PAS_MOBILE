import 'package:pas_project/model/makanan_model.dart';
import 'package:get/get.dart';

class ListmakananController extends GetxController {
  List<MakananModel> makananList = [
    MakananModel(
      nama: "Nasi Goreng Spesial",
      harga: "Rp25.000",
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar: "https://tse4.mm.bing.net/th/id/OIP.znFpL6C4h2Aqcs-WJZeRHAHaGP?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
      kategori: "Makanan Utama",
      rating: 4,
    ),
    MakananModel(
      nama: "Ayam Bakar Madu",
      harga: "Rp30.000",
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar: "https://th.bing.com/th/id/R.ce5df3d333c0a1dea287eb192fa7c21d?rik=6ZDwfMPiu1Sl2Q&riu=http%3a%2f%2f1.bp.blogspot.com%2f-rFgRwcB-qJw%2fUtNNEkWIzPI%2fAAAAAAAABdg%2fE09Hu9KOpmU%2fs1600%2fAyam%2bBakar.jpg&ehk=hTY1oD6OEadCHThcw0GQhnNw%2fBwrBP0imOBZomld7%2bg%3d&risl=&pid=ImgRaw&r=0",
      kategori: "Makanan Utama",
      rating: 5,
    ),
    MakananModel(
      nama: "Sate Ayam Madura",
      harga: "Rp28.000",
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar: "https://tse4.mm.bing.net/th/id/OIP.WDTeCiTtxCJVO7mpAVpfOQHaE8?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
      kategori: "Makanan Utama",
      rating: 3,
    ),
    MakananModel(
      nama: "Mie Ayam Bakso",
      harga: "Rp20.000",
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar: "https://tse4.mm.bing.net/th/id/OIP.O7QsZ5ax3crO8n2PbygMHgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
      kategori: "Makanan Utama",
      rating: 4,
    ),
    MakananModel(
      nama: "Es Teh Manis Jumbo",
      harga: "Rp8.000",
      deskripsi:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=800&q=80",
      kategori: "Minuman",
      rating: 5,
    ),
  ];
}
