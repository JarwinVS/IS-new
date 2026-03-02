import 'dart:convert';

// model from genero of a user
GenderModel ieModelFromJson(String str) =>
    GenderModel.fromJson(json.decode(str));

String ieModelToJson(GenderModel data) => json.encode(data.toJson());

class GenderModel {
  String? name;
  int? id;

  GenderModel({this.id, this.name});

  factory GenderModel.fromJson(Map<String, dynamic> json) => GenderModel(
        name: json['Gender'],
        id: json['IdGender'],
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Gender'] = this.name;
    data['IdGender'] = this.id;

    return data;
  }
}
