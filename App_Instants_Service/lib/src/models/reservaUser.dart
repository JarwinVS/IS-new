// model from reservation made for un usser

class ReservaUserModel {
  String? dateReservaton,
      hourReservation,
      regitrarionDateReservation,
      sPRegisterDate,
      nameReservation;

  int? idUserReservation, idReserva, idService;

  ReservaUserModel(
      {this.dateReservaton,
      this.hourReservation,
      this.idUserReservation,
      this.nameReservation,
      this.regitrarionDateReservation,
      this.sPRegisterDate,
      this.idReserva,
      this.idService});

  ReservaUserModel fromJson(Map<String, dynamic> json) {
    return ReservaUserModel(
      dateReservaton: json['ReservationDate'] ?? '',
      hourReservation: json['ReservationHour'] ?? '',
      regitrarionDateReservation: json['ReservationRegisterDate'] ?? '',
      nameReservation: json['PersonName'] ?? '',
      sPRegisterDate: json['SPRegisterDate'] ?? '',
      idUserReservation: json['IdPerson'] ?? '',
      idReserva: json['IdReservation'] ?? '',
      idService: json['Service_IdService'] ?? '',
    );
  }
}
