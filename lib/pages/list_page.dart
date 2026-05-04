import 'package:flutter/material.dart';
import 'detail_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {

  List<Pertemuan> pertemuan = [
    Pertemuan(
     title: "Pertemuan 1",
     subtitle: "Pengenalan Android",
    deskripsi: "Pada pertemuan pertama ini dibahas mengenai dasar-dasar pengembangan aplikasi Android serta pengenalan framework Flutter. Mahasiswa diperkenalkan dengan konsep dasar seperti struktur project, cara kerja aplikasi mobile, serta tools yang digunakan seperti Android Studio atau Visual Studio Code. Selain itu, dijelaskan juga kelebihan Flutter sebagai framework cross-platform yang dapat digunakan untuk membuat aplikasi Android dan iOS dalam satu basis kode.",
    ),  
    Pertemuan(
    title: "Pertemuan 2",
    subtitle: "Widget & Button",
    deskripsi: "Pada pertemuan ini mahasiswa mempelajari tentang widget sebagai komponen utama dalam Flutter. Widget digunakan untuk membangun tampilan antarmuka aplikasi. Selain itu, dipelajari juga penggunaan button seperti ElevatedButton, TextButton, dan IconButton. Mahasiswa memahami bagaimana cara menangani event ketika tombol ditekan serta bagaimana mengatur tampilan widget agar lebih menarik dan interaktif.",
    ),
    Pertemuan(
    title: "Pertemuan 3",
    subtitle: "Activity & Intent",
    deskripsi: "Materi pada pertemuan ini berfokus pada navigasi antar halaman dalam aplikasi Flutter. Mahasiswa belajar menggunakan Navigator untuk berpindah dari satu halaman ke halaman lain. Konsep ini mirip dengan Activity dan Intent pada Android native. Selain itu, mahasiswa juga mempelajari cara mengirim data antar halaman sehingga aplikasi menjadi lebih dinamis dan interaktif.",
    ),
    Pertemuan(
    title: "Pertemuan 4",
    subtitle: "Toast & AlertDialog",
    deskripsi: "Pada pertemuan ini dibahas cara menampilkan pesan kepada pengguna menggunakan Toast dan AlertDialog. Toast digunakan untuk memberikan notifikasi singkat, sedangkan AlertDialog digunakan untuk interaksi yang membutuhkan respon pengguna. Mahasiswa belajar bagaimana menampilkan dialog konfirmasi, pesan error, serta notifikasi sukses agar aplikasi lebih komunikatif.",
    ),
    Pertemuan(
    title: "Pertemuan 5",
    subtitle: "ListView",
    deskripsi: "Pertemuan ini membahas penggunaan ListView untuk menampilkan data dalam bentuk daftar. Mahasiswa belajar menggunakan ListView.builder untuk menampilkan data secara dinamis dan efisien. Selain itu, dipelajari juga bagaimana membuat item list yang menarik menggunakan ListTile dan Card. Konsep ini sangat penting karena banyak aplikasi menggunakan list untuk menampilkan data seperti kontak, produk, atau berita.",
  ),
    Pertemuan(
    title: "Pertemuan 6",
    subtitle: "Checkbox",
    deskripsi: "Pada pertemuan ini mahasiswa mempelajari penggunaan Checkbox sebagai komponen input. Checkbox digunakan untuk memilih lebih dari satu opsi. Mahasiswa belajar bagaimana mengelola state dari checkbox menggunakan setState serta bagaimana menggabungkan checkbox dengan logika pemrograman seperti kondisi if. Penggunaan checkbox sangat umum dalam form aplikasi.",
  ),
    Pertemuan(
    title: "Pertemuan 7",
    subtitle: "Radio Button",
    deskripsi: "Materi ini membahas penggunaan Radio Button untuk memilih satu opsi dari beberapa pilihan. Mahasiswa mempelajari bagaimana mengelompokkan radio button agar hanya satu yang bisa dipilih. Selain itu, dipelajari juga bagaimana menghubungkan nilai yang dipilih dengan logika program. Radio button sering digunakan dalam form seperti pemilihan jenis kelamin atau pilihan kategori.",
  ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Pertemuan")),
      body: ListView.builder(
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          final data = pertemuan[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.list),
              title: Text(data.title),
              subtitle: Text(data.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(pertemuan: data),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;
  final String deskripsi;

  Pertemuan({
    required this.title,
    required this.subtitle,
    required this.deskripsi,
  });
}