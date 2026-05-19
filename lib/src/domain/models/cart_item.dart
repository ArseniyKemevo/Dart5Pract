import 'identity.dart';

class CartItem implements Identity {
  @override
  final String id;
  final String userId;
  final String productId;
  final int quantity;
  final DateTime addedAt;

  const CartItem({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.addedAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'product_id': productId,
        'quantity': quantity,
        'added_at': addedAt.toIso8601String(),
      };

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      productId: map['product_id'] as String,
      quantity: map['quantity'] as int,
      addedAt: DateTime.parse(map['added_at'] as String),
    );
  }
}