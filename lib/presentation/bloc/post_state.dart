import 'package:equatable/equatable.dart';
import '../../domain/entities/post.dart';

enum PostStatus { initial, loading, success, failure }

class PostState extends Equatable {
  final PostStatus status;
  final List<Post> posts;
  final bool hasReachedMax;
  final String errorMessage;
  final String searchQuery;

  const PostState({
    this.status = PostStatus.initial,
    this.posts = const <Post>[],
    this.hasReachedMax = false,
    this.errorMessage = '',
    this.searchQuery = '',
  });

  List<Post> get displayPosts {
    if (searchQuery.isEmpty) return posts;
    return posts.where((post) {
      return post.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          post.body.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  PostState copyWith({
    PostStatus? status,
    List<Post>? posts,
    bool? hasReachedMax,
    String? errorMessage,
    String? searchQuery,
  }) {
    return PostState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [
    status,
    posts,
    hasReachedMax,
    errorMessage,
    searchQuery,
  ];
}
