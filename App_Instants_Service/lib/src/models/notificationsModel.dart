class NotificationModel {
  String? typeNotification, tittle, description, dateNotigications;

  int? fkPerson, fkServiceRe, idNotification, dias, horas, minutos;

  NotificationModel(
      {this.dateNotigications,
      this.description,
      this.fkPerson,
      this.fkServiceRe,
      this.idNotification,
      this.tittle,
      this.typeNotification,
      this.dias,
      this.horas,
      this.minutos});

  NotificationModel fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      idNotification: json['idNotifications'] ?? 0,
      fkPerson: json['fkPerson'] ?? 0,
      typeNotification: json['typeNotification'] ?? '',
      tittle: json['title'] ?? '',
      dateNotigications: json['dateNotifications'] ?? '',
      description: json['description'] ?? '',
      fkServiceRe: json['FkServiceRE'] ?? 0,
      dias: json['Dias'] ?? 0,
      horas: json['Horas'] ?? 0,
      minutos: json['Minutos'] ?? 0,
    );
  }
}
