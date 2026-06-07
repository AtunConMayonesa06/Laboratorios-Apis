import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  // ──────────────────────────────────────────────
  // GET ALL products
  // ──────────────────────────────────────────────
  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    }
    throw Exception('Error al obtener productos: ${response.statusCode}');
  }

  // ──────────────────────────────────────────────
  // GET ONE product by id
  // ──────────────────────────────────────────────
  Future<Product> getProduct(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/products/$id'));

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al obtener producto: ${response.statusCode}');
  }

  // ──────────────────────────────────────────────
  // CREATE product (POST)
  // ──────────────────────────────────────────────
  Future<Product> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Product.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al crear producto: ${response.statusCode}');
  }

  // ──────────────────────────────────────────────
  // UPDATE product (PUT)
  // ──────────────────────────────────────────────
  Future<Product> updateProduct(int id, Product product) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/products/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error al actualizar producto: ${response.statusCode}');
  }

  // ──────────────────────────────────────────────
  // DELETE product
  // ──────────────────────────────────────────────
  Future<bool> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/products/$id'));

    if (response.statusCode == 200) return true;
    throw Exception('Error al eliminar producto: ${response.statusCode}');
  }

  // ──────────────────────────────────────────────
  // GET categories
  // ──────────────────────────────────────────────
  Future<List<String>> getCategories() async {
    final response =
        await http.get(Uri.parse('$_baseUrl/products/categories'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.cast<String>();
    }
    throw Exception('Error al obtener categorías: ${response.statusCode}');
  }
}