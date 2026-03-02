//model from reservation principally made clients

class ReservaModel {
  String? cancelationReservation,
      dateReservaton,
      hourReservation,
      regitrarionDateReservation,
      nameReservation,
      domicileReservation,
      stateReserva,
      reservationHome,
      serviceName,
      phone;

  int? idUserReservation, timeReservation, idServie, timeHome;

  ReservaModel(
      {this.cancelationReservation,
      this.dateReservaton,
      this.domicileReservation,
      this.hourReservation,
      this.idUserReservation,
      this.nameReservation,
      this.regitrarionDateReservation,
      this.timeReservation,
      this.idServie,
      this.reservationHome,
      this.serviceName,
      this.stateReserva,
      this.timeHome,
      this.phone});

  ReservaModel fromJson(Map<String, dynamic> json) {
    return ReservaModel(
      dateReservaton: json['ReservationDate'] ?? '',
      hourReservation: json['ReservationHour'] ?? '',
      regitrarionDateReservation: json['ReservationRegisterDate'] ?? '',
      cancelationReservation: json['ReservationReasonCancellation'] ?? '',
      nameReservation: json['reservationName'] ?? '',
      domicileReservation: json['reservationHome'] ?? '',
      timeReservation: json['timeHome'] ?? 0,
      idUserReservation: json['Person_IdPerson'] ?? 0,
      idServie: json['idService'] ?? 0,
      stateReserva: json['ReservationState'] ?? '',
      reservationHome: json['reservationHome'] ?? '',
      timeHome: json['timeHome'] ?? 0,
      serviceName: json['ServiceName'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}
