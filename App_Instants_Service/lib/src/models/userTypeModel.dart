class TypeUser {
  String? name;
  int? id;

  TypeUser({this.name, this.id});

  TypeUser.fromJson(Map<String, dynamic> json)
      : name = json['displayName'],
        id = json['idEmployed'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.name;
    data['idEmployed'] = this.id;

    return data;
  }
}
