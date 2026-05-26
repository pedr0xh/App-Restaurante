class Pedido {
  int? id;
  int mesaId;
  int produtoId;
  int quantidade;
  String status;

  Pedido({
    this.id,
    required this.mesaId,
    required this.produtoId,
    required this.quantidade,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mesa_id': mesaId,
      'produto_id': produtoId,
      'quantidade': quantidade,
      'status': status,
    };
  }

  factory Pedido.fromMap(Map<String, dynamic> map) {
    return Pedido(
      id: map['id'],
      mesaId: map['mesa_id'],
      produtoId: map['produto_id'],
      quantidade: map['quantidade'],
      status: map['status'],
    );
  }
}
