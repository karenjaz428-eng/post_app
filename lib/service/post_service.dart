import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../model/post.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse("$baseUrl/posts"));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }
}


class MockApiService {
  Future<List<Post>> getPosts() async {
    final String response = await rootBundle.loadString('assets/mock_json.json');
    final List data = json.decode(response);

    return data.map((json) => Post.fromJson(json)).toList();
  }
}