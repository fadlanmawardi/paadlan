import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:smk_product_app/config/env.dart';
import 'package:smk_product_app/models/product.dart';
import 'package:http/http.dart' as http;

class ProductProvider extends ChangeNotifier {
  List<Product> allProducts = [];
  // final _uuid = Uuid();

  String _query = '';

  String get query => _query;
  // String newId() => _uuid.v4();

  // 🔍 search result
  List<Product> get products {
    if (_query.isEmpty) {
      return allProducts;
    } else {
      return allProducts
          .where(
            (product) =>
                product.name.toLowerCase().contains(
                  _query.toLowerCase(),
                ) ||
                (product.description != null &&
                    product.description!.toLowerCase().contains(
                      _query.toLowerCase(),
                    )),
          )
          .toList();
    }
  }

  Future<void> getProducts() async {
    try {
      final response = await http.get(Uri.parse('${Env.baseUrl}/products'));
      if (response.statusCode == 200) {
        print('berhasil fetch data');
     
        final List<Product> loadedProducts = productFromJson(
          response.body,
        ).toList();
        allProducts = loadedProducts;
        notifyListeners();
      } else {
        print('error fetch data');
      }
    } catch (e) {
      print('error: $e');
    }
  }

  //  update query
  void setQuery(String query) {
    _query = query;
    notifyListeners();
  }

  // 🔎 get product by id
  Product? getById(String id) {
    for (final product in allProducts) {
      if (product.id.toString() == id) {
        return product;
      }
    }
    return null;
  }

  void addproduct(Product product) async {
    try {
      final response = await http.post(
        Uri.parse('${Env.baseUrl}/product'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(product.toJson()),
      );
      if (response.statusCode == 201) {
        print('berhasil menambah data');
        allProducts.add(product);
      } else {
        print('gagal menambah data');
      }
    } catch (e) {
      print('error: ${e}');
    }
  }

  void updateproduct(Product product) async {
    for (final i in allProducts) {
      if (i.id == product.id) {
        final response = await http.put(
          Uri.parse('${Env.baseUrl}/product/${product.id}'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(product.toJson()),
        );
        if (response.statusCode == 200) {
          final index = allProducts.indexOf(i);
          allProducts[index] = product;
          print('berhasil update data');
        } else {
          print('gagal update data');
        }
      }
    }
  }

  void deleteProduct(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('${Env.baseUrl}/product/${id}'),
        headers: {'Content-Type': 'application/json'},
      );
      print(id);
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {
        print('Berhasil di Hapus');
        allProducts.removeWhere((p) => p.id.toString() == id);
        notifyListeners();
      } else {
        print("Gagal Untuk Menghapus");
      }
    } catch (e) {
      print('Error ${e}');
    }
  }
}
