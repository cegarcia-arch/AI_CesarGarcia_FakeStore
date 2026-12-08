class Producto {
  const Producto({
    required this.id,
    required this.titulo,
    required this.precio,
    required this.descripcion,
    required this.categoria,
    required this.imagen,
    this.calificacion,
  });

  final int id;
  final String titulo;
  final double precio;
  final String descripcion;
  final String categoria;
  final String imagen;
  final double? calificacion;

  factory Producto.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'];
    return Producto(
      id: (json['id'] as num).toInt(),
      titulo: json['title'] as String,
      precio: (json['price'] as num).toDouble(),
      descripcion: json['description'] as String,
      categoria: json['category'] as String,
      imagen: json['image'] as String,
      calificacion: rating is Map<String, dynamic>
          ? (rating['rate'] as num?)?.toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': titulo,
    'price': precio,
    'description': descripcion,
    'category': categoria,
    'image': imagen,
    if (calificacion != null) 'rating': {'rate': calificacion},
  };
}
