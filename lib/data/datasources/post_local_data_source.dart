import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

abstract class PostLocalDataSource {
  Future<void> cachePosts(List<PostModel> postsToCache);
  Future<List<PostModel>> getLastPosts();
}

const cachedPostsKey = 'CACHED_POSTS';

class PostLocalDataSourceImpl implements PostLocalDataSource {
  final SharedPreferences sharedPreferences;

  PostLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cachePosts(List<PostModel> postsToCache) {
    final List<Map<String, dynamic>> jsonList = postsToCache
        .map((post) => post.toJson())
        .toList();
    return sharedPreferences.setString(cachedPostsKey, json.encode(jsonList));
  }

  @override
  Future<List<PostModel>> getLastPosts() {
    final jsonString = sharedPreferences.getString(cachedPostsKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return Future.value(
        jsonList.map((json) => PostModel.fromJson(json)).toList(),
      );
    } else {
      throw Exception('Cache Exception');
    }
  }
}
