class InfoReservedaysModel {
  int? ayer, hoy, manana;

  InfoReservedaysModel({this.ayer, this.hoy, this.manana});

  InfoReservedaysModel fromJson(Map<String, dynamic> json) {
    return InfoReservedaysModel(
      ayer: json['ayer'] ?? 0,
      hoy: json['hoy'] ?? 0,
      manana: json['mañana'] ?? 0,
    );
  }
}
