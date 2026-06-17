import '../../home/model/product_model.dart';

class CartItemModel {
  CartItemModel({
    required this.product,
    required this.quantity,
  });

  final ProductModel product;
  int quantity;

  double get subtotal => product.price * quantity;
}
