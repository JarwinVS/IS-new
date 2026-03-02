//model from states of countrys

class StateModel {
  final int id;
  final String nameState;

  StateModel(this.nameState,this.id);

  StateModel.fromJson(Map<String, dynamic> json) : id=json['id'], nameState = json['name'];

  Map<String, dynamic> toJson() => {'id': id, 'name': nameState};
}
