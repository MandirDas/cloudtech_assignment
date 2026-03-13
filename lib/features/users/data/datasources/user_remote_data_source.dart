import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/error/failures.dart';

abstract class UserRemoteDataSource {
  Future<List<User>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient dioClient;

  UserRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<User>> getUsers() async {
    try {
      final response = await dioClient.dio.get('/users');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw const ServerFailure('Failed to fetch users');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.receiveTimeout || 
          e.type == DioExceptionType.connectionError) {
        throw const NetworkFailure('No internet connection');
      }
      if (e.response != null) {
        final statusCode = e.response!.statusCode;
        if (statusCode == 500 || statusCode == 501 || statusCode == 502) {
          throw const ServerFailure('Technical difficulty detected. Our servers are acting up.');
        }
      }
      throw ServerFailure(e.message ?? 'Server error occurred');
    } catch (e) {
      throw ServerFailure('Unexpected error: ${e.toString()}');
    }
  }
}
