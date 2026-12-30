import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_data_source.dart';
import '../datasources/post_remote_data_source.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;
  final PostLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  PostRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Post>>> getPosts(int page, int limit) async {
    if (await networkInfo.isConnected) {
      try {
        final remotePosts = await remoteDataSource.getPosts(page, limit);
        if (page == 1) {
          // Cache the first page of results
          await localDataSource.cachePosts(remotePosts);
        }
        return Right(remotePosts);
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      try {
        final localPosts = await localDataSource.getLastPosts();
        return Right(localPosts);
      } catch (e) {
        return const Left(NetworkFailure());
      }
    }
  }
}
