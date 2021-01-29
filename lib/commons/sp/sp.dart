import 'package:shared_preferences/shared_preferences.dart';

/// 本地缓存
class SP {
  /// 本地缓存实例
  final SharedPreferences _sp;

  ///
  SP(this._sp);

  ///
  SharedPreferences get sp => _sp;
}
