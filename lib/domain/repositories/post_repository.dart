import '../entities/post.dart';
import '../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class PostRepository {
  Future<Either<Failure, List<Post>>> getPosts(int page, int limit);
}
