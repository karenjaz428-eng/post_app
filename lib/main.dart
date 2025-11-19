import 'package:flutter/material.dart';
import 'package:post_appp/provider/provider.dart';
import 'package:provider/provider.dart';

import 'screens/post_list_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter API Demo',
        home: PostListScreen(),
      ),
    );
  }
}