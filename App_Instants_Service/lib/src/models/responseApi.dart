class ResponseApi {
  String? message;
  bool? state;
  Object? object;
  static String fromJson(Map<String, dynamic> json) {
    return json['message'];
  }
}
