//model with information of client

class ProfileModel {
  int? idUser;
  String? userName;
  String? identifcation;
  String? cell;
  String? addres;
  String? photo;
  String? birdthay;
  int? gender;
  String? nameGender;
  int? document;
  String? country;
  String? city;
  String? state;
  String? phone;

  ProfileModel(
      {this.idUser,
      this.userName,
      this.cell,
      this.identifcation,
      this.gender,
      this.document,
      this.addres,
      this.photo,
      this.birdthay,
      this.country,
      this.city,
      this.state,
      this.phone,
      this.nameGender});

  ProfileModel fromJson(Map<String, dynamic> json) {
    return ProfileModel(
        userName: json['PersonName'] ?? '',
        cell: json['PersonPhone1'] ?? '',
        identifcation: json['PersonIdentification'] ?? '',
        gender: json['IdGender'] ?? '',
        addres: json['PersonAddress'] ?? '',
        photo: json['PersonPhoto'] ?? '',
        birdthay: json['PersonDateBirth'] ?? '',
        country: json['country'] ?? '',
        city: json['City'] ?? '',
        state: json['Department'] ?? '',
        phone: json['PersonPhone1'] ?? '',
        nameGender: json['Gender'] ?? '');
  }
}
