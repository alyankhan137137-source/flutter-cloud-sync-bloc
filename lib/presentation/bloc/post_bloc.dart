import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/post_repository.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;
  int _currentPage = 1;
  static const int _limit = 10;

  PostBloc({required this.repository}) : super(const PostState()) {
    on<FetchPosts>(_onFetchPosts);
    on<RefreshPosts>(_onRefreshPosts);
    on<ToggleLikePost>(_onToggleLikePost);
    on<SearchPosts>(_onSearchPosts);
  }

  Future<void> _onFetchPosts(FetchPosts event, Emitter<PostState> emit) async {
    if (state.hasReachedMax) return;

    if (state.status == PostStatus.initial) {
      emit(state.copyWith(status: PostStatus.loading));
    }

    final result = await repository.getPosts(_currentPage, _limit);

    result.fold(
      (failure) {
        if (state.status == PostStatus.initial) {
          emit(
            state.copyWith(
              status: PostStatus.failure,
              errorMessage: failure.message,
            ),
          );
        } else {
          // If we already have items, we just show the error but keep the items
          emit(state.copyWith(errorMessage: failure.message));
        }
      },
      (posts) {
        if (posts.isEmpty) {
          emit(state.copyWith(hasReachedMax: true, status: PostStatus.success));
        } else {
          _currentPage++;
          emit(
            state.copyWith(
              status: PostStatus.success,
              posts: List.of(state.posts)..addAll(posts),
              hasReachedMax: false,
            ),
          );
        }
      },
    );
  }

  Future<void> _onRefreshPosts(
    RefreshPosts event,
    Emitter<PostState> emit,
  ) async {
    _currentPage = 1;
    emit(const PostState(status: PostStatus.loading));

    final result = await repository.getPosts(_currentPage, _limit);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: PostStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (posts) {
        _currentPage++;
        emit(
          state.copyWith(
            status: PostStatus.success,
            posts: posts,
            hasReachedMax: false,
          ),
        );
      },
    );
  }

  void _onToggleLikePost(ToggleLikePost event, Emitter<PostState> emit) {
    final updatedPosts = state.posts.map((post) {
      return post.id == event.postId
          ? post.copyWith(isLiked: !post.isLiked)
          : post;
    }).toList();

    emit(state.copyWith(posts: updatedPosts));
  }

  void _onSearchPosts(SearchPosts event, Emitter<PostState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }
}
