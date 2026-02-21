import 'package:shopping_cart_app/models/cart_item_model.dart';
import 'package:shopping_cart_app/models/products_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<Product> products;
  final List<CartItem> cart;

  CartLoaded({required this.products, required this.cart});

  double get totalPrice =>
      cart.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  int get totalItems => cart.fold(0, (sum, item) => sum + item.quantity);
}

class CartError extends CartState {}
