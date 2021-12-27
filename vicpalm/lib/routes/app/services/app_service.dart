import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/app/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_config_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_oss_sts_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_rsa_response_entity.dart';
import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:random_string/random_string.dart';
import 'package:uuid/uuid.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin AppService {
  /// 回话id
  String get ssdid => _ssdid.value;
  final _ssdid = AppCacheKeys.ssdidCacheKey
      .cacheKeyFromCacheOrCacheDefaultValue(const Uuid().v4())
      .obs;

  /// 随机16位salt字符串
  String get salt16 => _salt16.value;
  final _salt16 = (AppCacheKeys.salt16CacheKey
          .cacheKeyFromCacheOrCacheDefaultValue(randomNumeric(16)))
      .obs;

  /// 根据salt16自动生成加密控制器
  encrypt.Encrypter get salt16Encryptor {
    return encrypt.Encrypter(
      encrypt.AES(
        encrypt.Key.fromUtf8(salt16),
        mode: encrypt.AESMode.cbc,
        // padding: 'PKCS7',
      ),
    );
  }

  /// 根据salt16自动生成加密 IV
  encrypt.IV get salt16EncryptIV {
    return encrypt.IV.fromUtf8(salt16);
  }

  /// 根据salt16加密
  String salt16EncryptorEncrypt(String v) {
    return salt16Encryptor.encrypt(v, iv: salt16EncryptIV).base64;
  }

  /// 根据salt16解密
  String salt16EncryptorDecrypt(String v) {
    return salt16Encryptor.decrypt(
      encrypt.Encrypted.fromBase64(v),
      iv: salt16EncryptIV,
    );
  }

  /// 公钥 modulus exponent
  GetRsaResponseData get rsa => _rsa.value;
  final _rsa = (const ApiClientResult<GetRsaResponseData>()
              .dataFromCache(cacheKey: AppCacheKeys.rsaCacheKey) ??
          GetRsaResponseData())
      .obs;

  ///
  bool get rsaValid => rsa.modulus != null && rsa.exponent != null;

  /// 根据rsa自动生成公钥
  /// 建议使用 [computedRSAPublicKeyAsync]
  @Deprecated(
    'Use computedRSAPublicKeyAsync',
  )
  RSAPublicKey? get computedRSAPublicKey {
    if (rsa.modulus != null && rsa.exponent != null) {
      return RSAPublicKey(
        UtilHelper.base64ToBigInt(rsa.modulus!),
        UtilHelper.base64ToBigInt(rsa.exponent!),
      );
    }
    return null;
  }

  /// 根据rsa自动生成公钥
  Future<RSAPublicKey?> get computedRSAPublicKeyAsync async {
    if (!rsaValid) {
      await getAutoRsa();
    }
    if (rsaValid) {
      return RSAPublicKey(
        UtilHelper.base64ToBigInt(rsa.modulus!),
        UtilHelper.base64ToBigInt(rsa.exponent!),
      );
    }
    return null;
  }

  /// 根据rsa加密后的salt16
  /// 建议使用 [rsaEncryptedSalt16Async]
  @Deprecated(
    'Use rsaEncryptedSalt16Async',
  )
  String? get rsaEncryptedSalt16 => computedRSAPublicKey?.encrypt(salt16);

  /// 根据rsa加密后的salt16
  Future<String?> get rsaEncryptedSalt16Async async {
    final _computedRSAPublicKeyAsync = await computedRSAPublicKeyAsync;
    return _computedRSAPublicKeyAsync?.encrypt(salt16);
  }

  /// 配置
  GetConfigResponseData get config => _config.value;
  final _config = (const ApiClientResult<GetConfigResponseData>()
              .dataFromCache(cacheKey: AppCacheKeys.configCacheKey) ??
          GetConfigResponseData())
      .obs;

  /// 配置
  GetOssStsResponseData get ossSts => _ossSts.value;
  final _ossSts = (const ApiClientResult<GetOssStsResponseData>()
              .dataFromCache(cacheKey: AppCacheKeys.ossStsCacheKey) ??
          GetOssStsResponseData())
      .obs;

  /// 获取 rsa
  Future<GetRsaResponseData?> getAutoRsa() async {
    GetRsaResponseData? _data = rsa;
    bool _valid = false;
    try {
      // 从服务器获取
      final _result = await ApiClient()
          .getResult<GetRsaResponseData>(path: AppApiKeys.getRsa);
      _data = _result.data;
      _valid = _data != null && _data.modulus != null && _data.exponent != null;
      if (_valid) {
        // 更新
        _rsa(_data);
        // 缓存
        _result.toCache(cacheKey: AppCacheKeys.rsaCacheKey);
        return _data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAutoRsa',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 请求配置
  Future<bool> getConfig() async {
    try {
      // 从服务器获取
      final _result = await ApiClient()
          .getResult<GetConfigResponseData>(path: AppApiKeys.getConfig);
      if (_result.isDataValid) {
        // 更新
        _config(_result.data);
        // 缓存
        _result.toCache(cacheKey: AppCacheKeys.configCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getConfig',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 请求oss
  Future<bool> getOssSts() async {
    try {
      // 从服务器获取
      final _result = await ApiClient()
          .getResult<GetOssStsResponseData>(path: AppApiKeys.getOssSts);
      if (_result.isDataValid) {
        // 更新
        _ossSts(_result.data);
        // AliyunController().setBase(bucket: _result.data?.bucket ?? "");
        // 缓存
        _result.toCache(cacheKey: AppCacheKeys.ossStsCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOssSts',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
