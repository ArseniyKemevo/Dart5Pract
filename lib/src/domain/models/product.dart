import 'identity.dart';

class Product implements Identity {
  @override
  final String id;
  final String categoryId;
  final String title;
  final String? description;
  final double price;
  final int stockQuantity;

  const Product({
    required this.id,
    required this.categoryId,
    required this.title,
    this.description,
    required this.price,
    required this.stockQuantity,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'category_id': categoryId,
        'title': title,
        'description': description,
        'price': price,
        'stock_quantity': stockQuantity,
      };

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      categoryId: map['category_id'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      price: map['price'] as double,
      stockQuantity: map['stock_quantity'] as int,
    );
  }

  @override
  String toString() => "[$id] $title | Цена: $price руб. | На складе: $stockQuantity шт.";
}