import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';

abstract class CounterLocalDataSource {
  Future<int> getCounter();
  Future<void> saveCounter(int value);
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  final SharedPreferences sharedPreferences;

  CounterLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<int> getCounter() async {
    final value = sharedPreferences.getInt(AppConstants.counterKey);
    return value ?? 0;
  }

  @override
  Future<void> saveCounter(int value) async {
    await sharedPreferences.setInt(AppConstants.counterKey, value);
  }
}