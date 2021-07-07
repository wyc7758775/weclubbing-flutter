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
import 'package:com_weclubbing_vicpalm/routes/app/models/rsa_response_model.dart';
import 'package:com_weclubbing_vicpalm/routes/app/repositories/app_repository.dart';

/// 控制器
class AppController extends GetxController {
  /// 构造
  AppController();

  /// 请求
  final _appRepository = AppRepository();

  /// 初始化
  void init() {
    getAutoSSDID();
    getAutoSalt16();
    getAutoRsa();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 业务逻辑 start ------------------------------------------------------------

  /// 业务逻辑 end --------------------------------------------------------------

  /// 以下为数据层驱动，请勿修改 ----------------------------------------------------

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
  RsaModel get rsa => _rsa.value;
  final _rsa = RsaModel().obs;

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

  /// 获取回话id
  String getAutoSSDID() {
    // 从缓存获取
    final ssdidFromCache = MMKVStorage().getString(AppCacheKeys.ssdidCacheKey);
    // 生成并缓存
    final nextSsdid = ssdidFromCache ?? const Uuid().v4();
    MMKVStorage().setString(AppCacheKeys.ssdidCacheKey, nextSsdid);
    _ssdid(nextSsdid);
    return nextSsdid;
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
    // 从缓存获取
    final _cachedRsaDataString =
        MMKVStorage().getString(AppCacheKeys.rsaCacheKey);
    RsaResponseModel? _cachedData;
    try {
      // 序列化
      if (_cachedRsaDataString != null) {
        _cachedData = RsaResponseModel.fromJson(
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

    // 有效判断
    if (_cachedData?.data == null) {
      // 从服务器获取
      try {
        _cachedData = await _appRepository.getRsa();
        if (_cachedData.data != null &&
            _cachedData.data!.modulus != null &&
            _cachedData.data!.exponent != null) {
          // 缓存
          MMKVStorage().setString(
            AppCacheKeys.rsaCacheKey,
            json.encode(_cachedData.toJson()),
          );
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'getRsa from remote',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }

    _rsa(_cachedData?.data);
    return _cachedData?.data != null;
  }
}
