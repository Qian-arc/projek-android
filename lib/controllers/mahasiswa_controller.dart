import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/mahasiswa.dart';

class MahasiswaController extends GetxController {
  var mahasiswaList = <Mahasiswa>[].obs;
  var isLoading = true.obs;

  final String apiUrl = 'http://10.0.2.2:8000/api/mahasiswa';

  @override
  void onInit() {
    fetchMahasiswa();
    super.onInit();
  }

  Future<void> fetchMahasiswa() async {
    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {"Accept": "application/json"},
      );
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        mahasiswaList.value =
            data.map((item) => Mahasiswa.fromJson(item)).toList();
      } else {
        print("Gagal ambil data (${response.statusCode}): ${response.body}");
      }
    } catch (e) {
      print("Error fetchMahasiswa: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> addMahasiswa(Mahasiswa mahasiswa) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: json.encode(mahasiswa.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        await fetchMahasiswa();
        Get.snackbar("Berhasil", "Data mahasiswa berhasil disimpan");
      } else {
        print("Gagal simpan (${response.statusCode}): ${response.body}");
        Get.snackbar("Gagal (${response.statusCode})", response.body);
      }
    } catch (e) {
      print("Error addMahasiswa: $e");
    }
  }

  Future<void> updateMahasiswa(int id, Mahasiswa mahasiswa) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: json.encode(mahasiswa.toJson()),
      );

      if (response.statusCode == 200) {
        await fetchMahasiswa();
        Get.snackbar("Berhasil", "Data mahasiswa berhasil diperbarui");
      } else {
        print("Gagal update (${response.statusCode}): ${response.body}");
        Get.snackbar("Gagal (${response.statusCode})", response.body);
      }
    } catch (e) {
      print("Error updateMahasiswa: $e");
    }
  }

  Future<void> deleteMahasiswa(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$apiUrl/$id'),
        headers: {"Accept": "application/json"},
      );
      if (response.statusCode == 204 || response.statusCode == 200) {
        mahasiswaList.removeWhere((m) => m.id == id);
      }
    } catch (e) {
      print("Error deleteMahasiswa: $e");
    }
  }

  Future<void> hapusMahasiswa(int id) => deleteMahasiswa(id);
}