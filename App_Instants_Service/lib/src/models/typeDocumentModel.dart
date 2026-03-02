//model type document of usser

class TypeDocument {
  String? name;
  int? id;

  TypeDocument({this.name, this.id});

  TypeDocument.fromJson(Map<String, dynamic> json)
      : name = json['DocumentType'],
        id = json['IdDocumentType'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocumentType'] = this.name;
    data['IdDocumentType'] = this.id;

    return data;
  }
}
