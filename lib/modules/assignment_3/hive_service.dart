import 'package:hive/hive.dart';
import 'package:eduline_app/modules/assignment_2/services/api_model.dart';

class HiveService {
  final Box _box = Hive.box('appBox');
  final String _firstTimeKey = 'isFirstTime';

  bool isFirstTime() {
    return _box.get(_firstTimeKey, defaultValue: true);
  }

  void setFirstTimeFalse() {
    _box.put(_firstTimeKey, false);
  }

  final String _userBoxName = 'usersBox';

  /// Save list of users to Hive
  Future<void> cacheUsers(List<Users> users) async {
    final userBox = await Hive.openBox<Users>(_userBoxName);
    await userBox.clear();
    await userBox.addAll(users);
  }

  /// Retrieve cached users (if any)
  Future<List<Users>> getCachedUsers() async {
    final userBox = await Hive.openBox<Users>(_userBoxName);
    return userBox.values.toList();
  }

  /// Check if cached users exist
  Future<bool> hasCachedUsers() async {
    final userBox = await Hive.openBox<Users>(_userBoxName);
    return userBox.isNotEmpty;
  }

  /// Clear all cached user data
  Future<void> clearCachedUsers() async {
    final userBox = await Hive.openBox<Users>(_userBoxName);
    await userBox.clear();
  }
}
