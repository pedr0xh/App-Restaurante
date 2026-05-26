class Garcom {
  int? id;
  String nome;

  Garcom({this.id, required this.nome});

  Map<String, dynamic> toMap() {
    return {'id': id, 'nome': nome};
  }

  factory Garcom.fromMap(Map<String, dynamic> map) {
    return Garcom(id: map['id'], nome: map['nome']);
  }
}
