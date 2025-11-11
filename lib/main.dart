import 'package:flutter/material.dart';
import 'package:pagination/pagination_instagram/screens/feed.dart';
// import 'package:pagination/pagination_integer/integer_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pagination',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: const IntegerList(),
      home: Feed(),
    );
  }
}
