import 'dart:convert';

import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/helpers/util_helper.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/models/language_model.dart';
import 'package:weclubbing/commons/models/theme_model.dart';
import 'package:weclubbing/commons/theme/theme.dart';

import 'package:weclubbing/constants/cache_keys.dart';

import 'package:weclubbing/routes/app/constants/cache_keys.dart';
import 'package:weclubbing/routes/app/models/rsa_response_model.dart';
import 'package:weclubbing/routes/app/repositories/app_repository.dart';

/// 控制器
class AppController extends GetxController {
  /// 请求
  final AppRepository _appRepository;

  /// 本地缓存实例
  final SharedPreferences _sp;

  /// 初始化
  AppController(this._appRepository, this._sp);

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    await getAutoSSDID();
    await getAutoSalt16();
    getAppLanguageFromCache();
    getAppThemeFromCache();
    getAutoRsa();
  }

  /// 语言
  final language = const LanguageModel(
    languageCode: 'zh',
    scriptCode: 'Hans',
    countryCode: 'CN',
    locale: 'zh_CN',
  ).obs;

  /// 主题
  final theme = const ThemeModel(mode: ThemeMode.light).obs;

  /// 回话id
  final ssdid = ''.obs;

  /// 随机16位salt字符串
  final salt16 = ''.obs;

  /// 根据salt16自动生成加密控制器
  encrypt.Encrypter get salt16Encryptor {
    if (salt16 == null) {
      return null;
    }
    return encrypt.Encrypter(encrypt.AES(
      encrypt.Key.fromUtf8(salt16.value),
      mode: encrypt.AESMode.cbc,
      padding: 'PKCS7',
    ));
  }

  /// 公钥 modulus exponent
  final rsa = RsaModel().obs;

  /// 根据rsa自动生成公钥
  RSAPublicKey get computedRSAPublicKey {
    if (rsa.value?.modulus == null || rsa.value.exponent == null) {
      return null;
    }
    return RSAPublicKey(
      UtilHelper.base64ToBigInt(rsa.value.modulus),
      UtilHelper.base64ToBigInt(rsa.value.exponent),
    );
  }

  /// 获取缓存的语言设置
  Future<LanguageModel> getAppLanguageFromCache() async {
    /// 初始化模型
    LanguageModel _data;
    try {
      /// 从缓存获取
      final jsonString = _sp.getString(CacheKeys.appLanguageSetting);

      /// 序列化
      if (jsonString != null) {
        _data = LanguageModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
    } on Exception {
      ///
    }

    /// 有效判断
    if (_data == null ||
        _data.locale == null ||
        _data.languageCode == null ||
        _data.countryCode == null) {
      /// 默认
      _data ??= getDefaultAppLanguage();
    }

    /// 更新并返回
    language(_data);
    return _data;
  }

  /// 缓存语言设置
  void cacheAppLanguage(LanguageModel languageData) {
    _sp.setString(
      CacheKeys.appLanguageSetting,
      json.encode(languageData?.toJson()),
    );
  }

  /// 设置语言
  Future<void> setAppLanguage(LanguageModel data) async {
    /// 更新
    language(data);

    /// 设置
    Get.updateLocale(data.toLocale());

    /// 缓存
    cacheAppLanguage(data);
  }

  /// 获取缓存的主题设置
  Future<ThemeModel> getAppThemeFromCache() async {
    /// 初始化模型
    ThemeModel _data;
    try {
      /// 从缓存获取
      final jsonString = _sp.getString(CacheKeys.appThemeSetting);

      /// 序列化
      if (jsonString != null) {
        _data = ThemeModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
    } on Exception {
      ///
    }

    /// 有效判断
    if (_data == null || _data.mode == null) {
      /// 默认
      _data = getDefaultAppTheme();
    }

    /// 更新并返回
    theme(_data);
    return _data;
  }

  /// 缓存主题设置
  void cacheAppTheme(ThemeModel data) {
    _sp.setString(
      CacheKeys.appThemeSetting,
      json.encode(data?.toJson()),
    );
  }

  /// 设置主题
  Future<void> setAppTheme(ThemeModel data) async {
    /// 更新
    theme(data);

    /// 设置
    Get.changeTheme(
      data.mode == ThemeMode.light ? ThemeData.light() : ThemeData.dark(),
    );

    /// 缓存
    cacheAppTheme(data);
  }

  /// 获取回话id
  Future<String> getAutoSSDID() async {
    String ssdidFromCache;
    String nextSsdid;
    try {
      /// 从缓存获取
      ssdidFromCache = _sp.getString(AppCacheKeys.ssdidCacheKey);
    } on Exception {
      ///
    }

    /// 生成并缓存
    nextSsdid = ssdidFromCache ?? Uuid().v4();
    _sp.setString(AppCacheKeys.ssdidCacheKey, nextSsdid);

    /// 更新并返回
    ssdid(nextSsdid);
    return nextSsdid;
  }

  /// 获取 16 位字符串
  Future<String> getAutoSalt16() async {
    String saltFromCache;
    String nextSalt16;
    try {
      /// 从缓存获取
      saltFromCache = _sp.getString(AppCacheKeys.salt16CacheKey);
    } on Exception {
      ///
    }

    /// 生成并缓存
    nextSalt16 = saltFromCache ?? randomNumeric(16);
    _sp.setString(AppCacheKeys.salt16CacheKey, nextSalt16);

    /// 更新并返回
    salt16(nextSalt16);
    return nextSalt16;
  }

  /// 获取 rsa
  Future<RsaModel> getAutoRsa() async {
    RsaResponseModel _cachedData;
    try {
      /// 从缓存获取
      final _cachedRsaDataString = _sp.getString(AppCacheKeys.rsaCacheKey);

      /// 序列化
      if (_cachedRsaDataString != null) {
        _cachedData = RsaResponseModel.fromJson(
          json.decode(_cachedRsaDataString) as Map<String, dynamic>,
        );
      }
    } on Exception {
      ///
    }

    /// 有效判断
    if (_cachedData?.data == null) {
      /// 从服务器获取
      try {
        _cachedData = await _appRepository.getRsa();
        if (_cachedData != null &&
            _cachedData.data != null &&
            _cachedData.data.modulus != null &&
            _cachedData.data.exponent != null) {
          /// 缓存
          _sp.setString(
            AppCacheKeys.rsaCacheKey,
            json.encode(_cachedData.toJson()),
          );
        }
      } on Exception {
        ///
      }
    }

    /// 更新并返回
    rsa(_cachedData.data);
    return _cachedData.data;
  }
}
