// To parse this JSON data, do
//
//     final modelListPegawai = modelListPegawaiFromJson(jsonString);

import 'dart:convert';

ModelListPegawai modelListPegawaiFromJson(String str) => ModelListPegawai.fromJson(json.decode(str));

String modelListPegawaiToJson(ModelListPegawai data) => json.encode(data.toJson());

class ModelListPegawai {
  bool success;
  String message;
  List<Datum> data;

  ModelListPegawai({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ModelListPegawai.fromJson(Map<String, dynamic> json) => ModelListPegawai(
    success: json["success"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String id;
  String nama;
  String role;
  String phone;
  String email;
  String department;

  Datum({
    required this.id,
    required this.nama,
    required this.role,
    required this.phone,
    required this.email,
    required this.department,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    nama: json["nama"],
    role: json["role"],
    phone: json["phone"],
    email: json["email"],
    department: json["department"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "role": role,
    "phone": phone,
    "email": email,
    "department": department,
  };
}
