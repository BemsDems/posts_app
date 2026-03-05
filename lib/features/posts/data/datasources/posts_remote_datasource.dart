import 'package:dio/dio.dart';
import 'package:posts_app/features/posts/data/models/post_model.dart';

class PostsRemoteDataSource {
  final Dio _dio;

  const PostsRemoteDataSource(this._dio);

  Future<List<PostModel>> fetchPosts() async {
    final response = await _dio.get<List<dynamic>>(
      'https://jsonplaceholder.typicode.com/posts',
    );
    final data = response.data ?? [];
    return data
        .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
