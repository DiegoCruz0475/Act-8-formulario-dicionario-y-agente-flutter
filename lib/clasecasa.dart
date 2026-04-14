class Casa {
  final int id;
  final String nombre;
  final double precio;
  final String ubicacion;

  Casa({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.ubicacion,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'ubicacion': ubicacion,
    };
  }
}
