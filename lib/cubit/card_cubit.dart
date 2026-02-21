import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_app/cubit/cart_states.dart';
import 'package:shopping_cart_app/models/cart_item_model.dart';
import 'package:shopping_cart_app/models/products_model.dart';
import 'package:shopping_cart_app/services/api_services.dart';


class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final ApiService api = ApiService();

  List<Product> products = [];
  List<CartItem> cart = [];

  Future<void> fetchProducts() async {
    emit(CartLoading());
    try {
      products = await api.getProducts();
      emit(CartLoaded(products: products, cart: cart));
    } catch (e) {
      emit(CartError());
    }
  }

  void addToCart(Product product) {
    final index =
        cart.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      cart[index].quantity++;
    } else {
      cart.add(CartItem(product: product));
    }

    emit(CartLoaded(products: products, cart: cart));
  }

  void increaseQty(CartItem item) {
    item.quantity++;
    emit(CartLoaded(products: products, cart: cart));
  }

  void decreaseQty(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      cart.remove(item);
    }
    emit(CartLoaded(products: products, cart: cart));
  }
}
