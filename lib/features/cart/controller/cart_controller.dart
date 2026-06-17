import 'package:get/get.dart';

import '../../home/model/product_model.dart';
import '../model/cart_item_model.dart';

class CartController extends GetxController {
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  int get totalItems {
    int total = 0;

    for (final item in cartItems) {
      total = total + item.quantity;
    }

    return total;
  }

  double get totalAmount {
    double total = 0;

    for (final item in cartItems) {
      total = total + getItemSubtotal(item);
    }

    return total;
  }

  double getItemSubtotal(CartItemModel item) {
    return item.product.price * item.quantity;
  }

  void addToCart(ProductModel product) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      cartItems.add(CartItemModel(product: product, quantity: 1));
      return;
    }

    cartItems[index].quantity++;
    cartItems.refresh();
  }

  void increaseQuantity(int productId) {
    final index = cartItems.indexWhere((item) => item.product.id == productId);
    if (index == -1) {
      return;
    }

    cartItems[index].quantity++;
    cartItems.refresh();
  }

  void decreaseQuantity(int productId) {
    final index = cartItems.indexWhere((item) => item.product.id == productId);
    if (index == -1) {
      return;
    }

    if (cartItems[index].quantity == 1) {
      removeFromCart(productId);
      return;
    }

    cartItems[index].quantity--;
    cartItems.refresh();
  }

  void removeFromCart(int productId) {
    cartItems.removeWhere((item) => item.product.id == productId);
  }

  void clearCart() {
    cartItems.clear();
  }
}
