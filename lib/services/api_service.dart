import 'dart:convert';
import 'package:fakestore_angelinaparamitha/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService{
  static const String baseURL = "https://fakestoreapi.com/products/3";
  static const String apiKey = ;
}

Future<List<Product>> getAllProducts() async {
  final response = await http.get(Uri.parse("$baseURL/products?api_key=$apiKey")
  ,
  );
  
  final data = jsonDecode(response.body) as List;
  if (response.statusCode == 200){
    return data.map((json) => Product.fromJson(json)).toList();
  }
  throw Exception('Gagal memanggil data!');
}