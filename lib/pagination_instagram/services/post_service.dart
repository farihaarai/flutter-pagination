import 'dart:math';

import 'package:pagination/pagination_instagram/models/post.dart';

class PostService {
  Future<List<Post>> fetchPosts(int page) async {
    await Future.delayed(Duration(seconds: 2));

    return List.generate(10, (index) {
      final id = 'post_${page}_$index';
      final imageNumber = Random().nextInt(500) + page * 10;

      return Post(
        id: id,
        imageUrl: "https://picsum.photos/id/$imageNumber/500/600",
        caption: 'Caption for post $id',
      );
    });
  }
}
