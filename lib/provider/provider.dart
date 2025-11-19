import 'package:flutter/material.dart';

import '../model/post.dart';
import '../service/post_service.dart';


class PostProvider extends ChangeNotifier {
  //final ApiService apiService = ApiService();
  final MockApiService apiService = MockApiService();

  List<Post> posts = [];
  bool isLoading = false;

  Future<void> fetchPosts() async {
    isLoading = true;
    notifyListeners();

    posts = await apiService.getPosts();

    isLoading = false;
    notifyListeners();
  }
}