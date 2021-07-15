import 'dart:convert';

import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:random_string/random_string.dart';
import 'package:uuid/uuid.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/app/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_config_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_rsa_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/repositories/app_repository.dart';

/// 数据层服务
mixin AppService {
  /// 请求
  final _appRepository = AppRepository();

  /// 回话id
  String get ssdid => _ssdid.value;
  final _ssdid = ''.obs;

  /// 随机16位salt字符串
  String get salt16 => _salt16.value;
  final _salt16 = ''.obs;

  /// 根据salt16自动生成加密控制器
  encrypt.Encrypter get salt16Encryptor {
    return encrypt.Encrypter(encrypt.AES(
      encrypt.Key.fromUtf8(_salt16.value),
      mode: encrypt.AESMode.cbc,
      // padding: 'PKCS7',
    ));
  }

  /// 公钥 modulus exponent
  GetRsaResponseData get rsa => _rsa.value;
  final _rsa = GetRsaResponseData().obs;

  /// 根据rsa自动生成公钥
  RSAPublicKey? get computedRSAPublicKey {
    if (rsa.modulus != null && rsa.exponent != null) {
      return RSAPublicKey(
        UtilHelper.base64ToBigInt(rsa.modulus!),
        UtilHelper.base64ToBigInt(rsa.exponent!),
      );
    }
    return null;
  }

  /// 配置
  GetConfigResponseData get config => _config.value;
  final _config = GetConfigResponseData().obs;

  /// 获取回话id
  String getAutoSSDID() {
    String? nextSsdid;
    try {
      // 从缓存获取
      final ssdidFromCache =
          MMKVStorage().getString(AppCacheKeys.ssdidCacheKey);
      // 生成并缓存
      nextSsdid = ssdidFromCache ?? const Uuid().v4();
      if (nextSsdid != ssdidFromCache) {
        MMKVStorage().setString(AppCacheKeys.ssdidCacheKey, nextSsdid);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAutoSSDID',
        error: error,
        stackTrace: stackTrace,
      );
    }
    _ssdid(nextSsdid);
    return nextSsdid!;
  }

  /// 获取 16 位字符串
  String getAutoSalt16() {
    // 从缓存获取
    final saltFromCache = MMKVStorage().getString(AppCacheKeys.salt16CacheKey);
    // 生成并缓存
    final nextSalt16 = saltFromCache ?? randomNumeric(16);
    MMKVStorage().setString(AppCacheKeys.salt16CacheKey, nextSalt16);
    _salt16(nextSalt16);
    return nextSalt16;
  }

  /// 获取 rsa
  Future<bool> getAutoRsa() async {
    GetRsaResponseData? _data;
    try {
      // 从缓存获取
      final _cachedRsaDataString =
          MMKVStorage().getString(AppCacheKeys.rsaCacheKey);
      // 序列化
      if (_cachedRsaDataString != null) {
        _data = GetRsaResponseData().fromJson(
          json.decode(_cachedRsaDataString) as Map<String, dynamic>,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAutoRsa from cache',
        error: error,
        stackTrace: stackTrace,
      );
    }
    try {
      // 有效判断
      if (_data == null || _data.exponent == null || _data.modulus == null) {
        // 从服务器获取
        final _result = await _appRepository.getRsa();
        _data = _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAutoRsa',
        error: error,
        stackTrace: stackTrace,
      );
    }
    final _valid =
        _data != null && _data.modulus != null && _data.exponent != null;
    if (_valid) {
      _rsa(_data);
      // 缓存
      MMKVStorage().setString(
        AppCacheKeys.rsaCacheKey,
        json.encode(_data!.toJson()),
      );
    }
    return _valid;
  }

  /// 请求配置
  Future<GetConfigResponseData> getConfig() async {
    // 从服务器获取
    final _result = await _appRepository.getConfig();
    if (_result.isDataValid) {
      return _result.data!;
    }
    return GetConfigResponseData();
  }
}
