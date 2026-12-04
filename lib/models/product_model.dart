class Product {
  final int? id;
  final String nombre;
  final double precio;
  final int stock;
  final int categoriaId;

  Product({
    this.id,
    required this.nombre,
    required this.precio,
    required this.stock,
    required this.categoriaId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'stock': stock,
      'categoriaId': categoriaId,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      nombre: map['nombre'],
      precio: map['precio'],
      stock: map['stock'],
      categoriaId: map['categoriaId'],
    );
  }
}