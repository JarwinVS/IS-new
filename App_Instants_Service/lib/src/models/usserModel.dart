class UsuarioModel {
  int? idUser;
  final String userName;
  final String identifcation;
  String? cell;
  final String addres;
  final String photo;
  final String birdthay;
  final int gender;
  int? document;
  final String country;

  final String city;
  final String state;
  String? nameGender;
  int? idEmployed;
  UsuarioModel(
      {this.idUser,
      required this.userName,
      this.cell,
      required this.identifcation,
      required this.gender,
      this.document,
      required this.addres,
      required this.photo,
      required this.birdthay,
      required this.country,
      required this.city,
      required this.state,
      this.nameGender,
      this.idEmployed});

  static UsuarioModel fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      userName: json['PersonName'] ?? '',
      cell: json['PersonPhone1'] ?? '',
      identifcation: json['PersonIdentification'] ?? '',
      gender: json['IdGender'] ?? 0,
      document: json['DocumentType_IdDocumentType'] ?? 0,
      addres: json['PersonAddress'] ?? '',
      photo: json['PersonPhoto'] ?? '',
      birdthay: json['PersonDateBirth'] ?? '',
      country: json['country'] ?? '',
      city: json['City'] ?? '',
      state: json['Department'] ?? '',
      idUser: null,
      nameGender: json['Gender'] ?? '',
      idEmployed: json['employed'] ?? 0,
    );
  }
}
