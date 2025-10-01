import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:product_app/features/data/product_model.dart';

abstract class ProductRepo {
  Future<Either<String, List<ProductModel>>> getProducts();
}

class ProProductRepo extends ProductRepo {
  @override
  Future<Either<String, List<ProductModel>>> getProducts() async {
    try {
      final uri = Uri.parse('https://fakestoreapi.com/products');
      final response = await http.get(uri);
      final List<dynamic> jsonresponse = json.decode(response.body);
      debugPrint(response.body);
      final List<ProductModel> products = jsonresponse
          .map((e) => ProductModel.fromJson(e))
          .toList();
      return right(products);
    } catch (e) {
      return left(e.toString());

    }
  }
}
