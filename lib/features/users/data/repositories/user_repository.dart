import '../datasources/user_remote_data_source.dart';
import '../models/user_model.dart';
import '../../../../core/error/failures.dart';

class UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepository({required this.remoteDataSource});

  Future<List<User>> getUsers() async {
    try {
      return await remoteDataSource.getUsers();
    } catch (e) {
      if (e is Failure) rethrow;
      throw ServerFailure(e.toString());
    }
  }
}
