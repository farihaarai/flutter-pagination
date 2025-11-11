import 'package:flutter/material.dart';
import 'package:pagination/pagination_instagram/models/post.dart';
import 'package:pagination/pagination_instagram/services/post_service.dart';

class Feed extends StatefulWidget {
  const Feed({super.key});

  @override
  State<Feed> createState() => _FeedState();
}

class _FeedState extends State<Feed> {
  final PostService postService = PostService();

  // List of all posts loaded so far
  List<Post> posts = [];

  int page = 1;

  // Indicates if we are currently loading more posts
  bool isLoadingMore = false;

  // Is the FIRST loading happening?
  bool isFirstLoad = true;

  // Determines if more posts are available
  bool hasMore = true;

  @override
  void initState() {
    super.initState();
    loadFirstPage();
  }

  // Loads the FIRST page of posts
  Future<void> loadFirstPage() async {
    final newPosts = await postService.fetchPosts(1);
    setState(() {
      posts = newPosts;
      isFirstLoad = false;
      page = 1;
      hasMore = true;
    });
  }

  // Loads NEXT page (when scrolled)
  Future<void> loadMore() async {
    // Prevent multiple calls while loading
    if (isLoadingMore || !hasMore) return;

    setState(() {
      isLoadingMore = true;
    });

    // Fetch next page
    final newPosts = await postService.fetchPosts(page + 1);

    setState(() {
      posts.addAll(newPosts); // Append new posts
      page++; // Increase page number
      isLoadingMore = false; // Stop loading indicator

      if (newPosts.isEmpty) hasMore = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Instagram")),
      body: isFirstLoad
          ? Center(child: CircularProgressIndicator())
          : buildListView(),
    );
  }

  //  Main ListView with infinite scroll functionality
  Widget buildListView() {
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollInfo) {
        if (!isLoadingMore &&
            scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
          loadMore();
        }
        return false;
      },
      child: ListView.builder(
        itemCount: posts.length + 1,
        itemBuilder: (context, index) {
          if (index == posts.length) {
            return isLoadingMore
                ? Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SizedBox();
          }
          final post = posts[index];
          return buildPost(post);
        },
      ),
    );
  }

  // Builds a single Instagram-style post
  Widget buildPost(Post post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(post.imageUrl, height: 300, fit: BoxFit.cover),
        Padding(
          padding: EdgeInsets.all(12),
          child: Text(post.caption, style: TextStyle(fontSize: 16)),
        ),
        Divider(),
      ],
    );
  }
}
