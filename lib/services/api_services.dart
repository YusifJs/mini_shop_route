import 'package:dio/dio.dart';
import 'package:shopping_cart_app/models/products_model.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<Product>> getProducts() async {
    final response = await dio.get('https://dummyjson.com/products');

    List data = response.data['products'];

    return data.map((e) => Product.fromJson(e)).toList();
  }
}
