import 'package:flutter/material.dart';
import 'package:week_4/models/post.dart';
import 'package:week_4/services/api_service.dart';
import 'package:week_4/widgets/loading_indicator.dart';
import 'package:week_4/widgets/error_widget.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = ApiService.fetchPosts();
  }

  void _retryFetch() {
    setState(() {
      _postsFuture = ApiService.fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
      ),
      body: FutureBuilder<List<Post>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingIndicator(message: 'Loading posts...');
          } else if (snapshot.hasError) {
            return CustomErrorWidget(
              message: 'Failed to load posts: ${snapshot.error}',
              onRetry: _retryFetch,
            );
          } else if (snapshot.hasData) {
            final posts = snapshot.data!;
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                      post.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(post.body),
                    onTap: () {
                      // Navigate to post details if needed
                    },
                  ),
                );
              },
            );
          } else {
            return const CustomErrorWidget(
              message: 'No posts available',
            );
          }
        },
      ),
    );
  }
}