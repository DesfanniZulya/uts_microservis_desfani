import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model_pegawai.dart';

class PegawaiService {
  // Ganti dengan IP server kamu (pakai ipconfig di cmd)
  static const String baseUrl = "http://192.168.17.194:8085";

  // ✅ Ambil daftar pegawai
  Future<List<Datum>> getPegawai() async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/listPegawai.php'));
      print("📥 Response getPegawai: ${res.body}");

      if (res.statusCode == 200) {
        final data = modelListPegawaiFromJson(res.body);
        return data.data;
      } else {
        throw Exception("Gagal memuat data pegawai");
      }
    } catch (e) {
      throw Exception("Terjadi kesalahan saat memuat data: $e");
    }
  }

  // ✅ Tambah Pegawai (ID otomatis dari MySQL)
  Future<bool> addPegawai({
    required String nama,
    required String role,
    required String phone,
    required String email,
    required String department,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/addPegawai.php');

      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'nama': nama,
          'role': role,
          'phone': phone,
          'email': email,
          'department': department,
        }),
      );

      print("📦 Response addPegawai: ${res.body}");

      if (res.statusCode != 200) {
        print("❌ Status Code: ${res.statusCode}");
        return false;
      }

      final jsonRes = json.decode(res.body);

      if (jsonRes is Map && jsonRes['success'] == true) {
        return true;
      } else {
        print("❌ Gagal addPegawai: ${jsonRes['message']}");
        return false;
      }
    } catch (e) {
      print("💥 Error addPegawai: $e");
      return false;
    }
  }

  // ✅ Update Pegawai
  Future<bool> updatePegawai({
    required String id,
    required String nama,
    required String role,
    required String phone,
    required String email,
    required String department,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/editPegawai.php');

      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'id': id,
          'nama': nama,
          'role': role,
          'phone': phone,
          'email': email,
          'department': department,
        }),
      );

      print("📦 Response updatePegawai: ${res.body}");

      if (res.statusCode != 200) {
        print("❌ Status Code: ${res.statusCode}");
        return false;
      }

      final jsonRes = json.decode(res.body);

      if (jsonRes is Map && jsonRes['success'] == true) {
        return true;
      } else {
        print("❌ Gagal updatePegawai: ${jsonRes['message']}");
        return false;
      }
    } catch (e) {
      print("💥 Error updatePegawai: $e");
      return false;
    }
  }

  // ✅ Hapus Pegawai
  Future<bool> deletePegawai(String id) async {
    try {
      final url = Uri.parse('$baseUrl/deletePegawai.php');
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'id': id}), // pastikan id = String
      );

      print("📦 Response deletePegawai: ${res.body}");

      if (res.statusCode != 200) return false;

      final jsonRes = json.decode(res.body);
      if (jsonRes is Map && jsonRes['success'] == true) {
        return true;
      } else {
        print("❌ Gagal deletePegawai: ${jsonRes['message']}");
        return false;
      }
    } catch (e) {
      print("💥 Error deletePegawai: $e");
      return false;
    }
  }

}
