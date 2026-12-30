import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object> get props => [];
}

class FetchPosts extends PostEvent {}

class RefreshPosts extends PostEvent {}

class ToggleLikePost extends PostEvent {
  final int postId;

  const ToggleLikePost(this.postId);

  @override
  List<Object> get props => [postId];
}

class SearchPosts extends PostEvent {
  final String query;

  const SearchPosts(this.query);

  @override
  List<Object> get props => [query];
}
