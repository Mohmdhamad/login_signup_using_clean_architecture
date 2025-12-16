import '../../../../core/database/api/end_ponits.dart';
import '../../../../core/database/cache/cache_helper.dart';

class AuthLocalDataSource {
  final CacheHelper cache;

  AuthLocalDataSource({required this.cache});

  Future<void> saveToken({required String token}) async {
    await cache.saveData(key: ApiKey.token, value: token);
  }

  getToken() {
    return cache.getData(key: ApiKey.token);
  }

  Future<void> clearToken() async {
    await cache.removeData(key: ApiKey.token);
  }
}
