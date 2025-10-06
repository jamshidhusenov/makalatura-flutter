import 'package:dartz/dartz.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:makalatura/core/services/secure_storage_service.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/login/domain/entities/user.dart';
import 'package:makalatura/features/login/domain/repositories/user_repository.dart';

class LoginUserUseCase {
  final UserRepository repository;

  LoginUserUseCase(this.repository);

  Future<Either<Failure, User>> call(
    String phoneNumber,
    String password,
  ) async {
    return await repository.loginUser(phoneNumber, password);
  }

  Future<void> saveAccessToken(String accessToken, String refreshToken) async {
    final storage = SecureStorageService();
    await storage.write(key: "accessToken", value: accessToken);
    await storage.write(key: "refreshToken", value: refreshToken);
    final login = Hive.box('profpack_makalatura_login');
    login.put('logged', 1);
  }

  Future<String> getAccessToken() async {
    final storage = SecureStorageService();
    String? value = await storage.read(key: "accessToken");
    return value ?? "access token not found";
  }
}
