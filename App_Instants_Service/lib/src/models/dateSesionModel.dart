// model from dates of session for the user
class DateSesion {
  final int idPerson;
  final String personName;
  final String personPhone1;
  final String personPhoto;
  final String personAddress;
  final String personDateBirth;
  final String gender;
  final String role;
  final String city;

  DateSesion({
    required this.idPerson,
    required this.personName,
    required this.personPhone1,
    required this.personPhoto,
    required this.personAddress,
    required this.personDateBirth,
    required this.gender,
    required this.role,
    required this.city,
  });
  /*
   * parsea o deserializa los datos obtenidos de la Api 
   * y retorna un objeto DataSuperHeroe
   */
  static DateSesion fromJson(Map<String, dynamic> json) {
    return DateSesion(
      idPerson: json['IdPerson'],
      personName: json['PersonName'],
      personPhone1: json['PersonPhone1'],
      personPhoto: json['PersonPhoto'],
      personAddress: json['PersonAddress'],
      personDateBirth: json['PersonDateBirth'],
      gender: json['Gender'],
      role: json['Role'],
      city: json['City'],
    );
  }
}
