import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mahasiswa_controller.dart';
import '../models/mahasiswa.dart';

class EditMahasiswaView extends StatefulWidget {
  final Mahasiswa mahasiswa;
  const EditMahasiswaView({super.key, required this.mahasiswa});

  @override
  State<EditMahasiswaView> createState() => _EditMahasiswaViewState();
}

class _EditMahasiswaViewState extends State<EditMahasiswaView> {
  final MahasiswaController controller = Get.find();

  late TextEditingController npmController;
  late TextEditingController namaController;
  late TextEditingController tempatLahirController;
  late TextEditingController tanggalLahirController;
  late TextEditingController sexController;
  late TextEditingController alamatController;
  late TextEditingController telpController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    npmController = TextEditingController(text: widget.mahasiswa.npm);
    namaController = TextEditingController(text: widget.mahasiswa.nama);
    tempatLahirController = TextEditingController(text: widget.mahasiswa.tempatLahir);
    tanggalLahirController = TextEditingController(text: widget.mahasiswa.tanggalLahir);
    sexController = TextEditingController(text: widget.mahasiswa.sex);
    alamatController = TextEditingController(text: widget.mahasiswa.alamat);
    telpController = TextEditingController(text: widget.mahasiswa.telp);
    emailController = TextEditingController(text: widget.mahasiswa.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Mahasiswa")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: npmController, decoration: const InputDecoration(labelText: "NPM")),
            TextField(controller: namaController, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: tempatLahirController, decoration: const InputDecoration(labelText: "Tempat Lahir")),
            TextField(controller: tanggalLahirController, decoration: const InputDecoration(labelText: "Tanggal Lahir")),
            TextField(controller: sexController, decoration: const InputDecoration(labelText: "Jenis Kelamin")),
            TextField(controller: alamatController, decoration: const InputDecoration(labelText: "Alamat")),
            TextField(controller: telpController, decoration: const InputDecoration(labelText: "Telepon")),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final updated = Mahasiswa(
                  id: widget.mahasiswa.id,
                  npm: npmController.text,
                  nama: namaController.text,
                  tempatLahir: tempatLahirController.text,
                  tanggalLahir: tanggalLahirController.text,
                  sex: sexController.text,
                  alamat: alamatController.text,
                  telp: telpController.text,
                  email: emailController.text,
                );
                controller.updateMahasiswa(widget.mahasiswa.id!, updated);
                Get.back();
              },
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}