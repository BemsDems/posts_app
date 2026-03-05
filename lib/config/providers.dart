import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posts_app/features/posts/data/datasources/posts_remote_datasource.dart';
import 'package:posts_app/features/posts/data/models/post_model.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

final postsDataSourceProvider = Provider<PostsRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return PostsRemoteDataSource(dio);
});

final postsProvider = FutureProvider<List<PostModel>>((ref) async {
  final dataSource = ref.watch(postsDataSourceProvider);
  return dataSource.fetchPosts();
});
