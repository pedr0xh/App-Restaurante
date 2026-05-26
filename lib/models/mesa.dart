class Mesa {
  int? id;
  int numero;
  bool ocupada;
  String garcom;
  int tempo;

  Mesa({
    this.id,
    required this.numero,
    this.ocupada = false,
    this.garcom = '',
    this.tempo = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'numero': numero,
      'ocupada': ocupada ? 1 : 0,
      'garcom': garcom,
      'tempo': tempo,
    };
  }

  factory Mesa.fromMap(Map<String, dynamic> map) {
    return Mesa(
      id: map['id'],
      numero: map['numero'],
      ocupada: map['ocupada'] == 1,
      garcom: map['garcom'],
      tempo: map['tempo'],
    );
  }
}
