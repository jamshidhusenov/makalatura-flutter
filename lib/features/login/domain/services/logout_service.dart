import 'package:hive_flutter/hive_flutter.dart';
import 'package:makalatura/core/services/secure_storage_service.dart';

class LogoutService {
  Future<bool> logout() async {
    try {
      final storage = SecureStorageService();
      // Clear tokens
      await storage.delete(key: "accessToken");
      await storage.delete(key: "refreshToken");

      // Clear login status
      final login = Hive.box('profpack_makalatura_login');
      await login.delete('logged');
      return true;
    } catch (e) {
      return false;
    }
  }
}
