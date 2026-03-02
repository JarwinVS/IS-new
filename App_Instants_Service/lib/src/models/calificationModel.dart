//Model from calification of a service

class CalificationServiceModel {
  String? comment;

  int? fkService, idCalification;
  double? calification;

  CalificationServiceModel(
      {this.calification, this.comment, this.fkService, this.idCalification});

  CalificationServiceModel fromJson(Map<String, dynamic> json) {
    return CalificationServiceModel(
      idCalification: json['idCommentCalifation'] ?? 0,
      calification: json['califation'].toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      fkService: json['fkService'] ?? 0,
    );
  }
}
