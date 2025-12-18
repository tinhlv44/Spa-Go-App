import 'package:dartz/dartz.dart';
import '../error/exceptions.dart';
import '../error/failures.dart';

abstract class BaseRepository {
  Future<Either<Failure, T>> safeCall<T>(Future<T> Function() task) async {
    try {
      final result = await task();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnexpectedFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
