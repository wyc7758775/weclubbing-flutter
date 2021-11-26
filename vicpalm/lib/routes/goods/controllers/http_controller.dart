import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math' as math;

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/loading/loading.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as Get;
import 'package:hex/hex.dart';
import 'package:pointycastle/api.dart';
import 'package:pointycastle/digests/sha256.dart';
import 'package:pointycastle/macs/hmac.dart';
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 请求类型
enum HttpMethod {
  ///
  get,

  ///
  post,

  ///
  patch,

  ///
  delete,
}

/// 网络请求
class HttpControl {
  static final HttpControl _instance = HttpControl._internal();

  ///
  Dio? dio;

  ///
  Options? options;

  ///
  Loading? loading;

  /// 请求任务栈
  List<String> taskList = [];

  /// 提供了一个工厂方法来获取该类的实例
  factory HttpControl() {
    return _instance;
  }

  /// 通过私有方法_internal()隐藏了构造方法，防止被误创建
  HttpControl._internal() {
    // 初始化
    init();
  }
  // Singleton._internal(); // 不需要初始化

  /// 初始化
  void init() {
    dio = Dio();
    dio!.options.connectTimeout = 50000;
    dio!.options.receiveTimeout = 20000;
    httpLog();
  }

  ///
  Future<T?> get<T>(
    String action, {
    Map<String, Object?>? data,
    Map<dynamic, dynamic>? model,
    bool? loading,
    bool? showTips,
    Function? success,
    Function? fail,
  }) async {
    return call<T>(
      action,
      data: data,
      model: model,
      method: HttpMethod.get,
      loading: loading,
      showTips: showTips,
      success: success,
      fail: fail,
    );
  }

  /// post
  Future<T?> post<T>(
    String action, {
    Map<String, Object?>? data,
    Map<dynamic, dynamic>? model,
    bool? loading,
    bool? showTips,
    Function? success,
    Function? fail,
  }) async {
    return call<T>(
      action,
      data: data,
      model: model,
      method: HttpMethod.post,
      loading: loading,
      showTips: showTips,
      success: success,
      fail: fail,
    );
  }

  /// 下载文件
  Future<String> downloadFile(String path,
      {Function? onProgress, Function? onSuccess}) async {
    Dio dio = Dio();
//    dio.options.connectTimeout = 10000;
//    dio.options.receiveTimeout = 10000;
//    await dio.download(
//        "https://raw.githubusercontent.com/xuelongqy/flutter_easyrefresh/master/art/pkg/EasyRefresh.apk",
//        "/storage/emulated/0/AAAAAA.apk");
    String url =
        "https://oss.vicpalm.com/upload/merchant/audio/2021/09/08/11/21/00/99_sfA6wm.aac";
    final temp = url.split("/");
    // ignore: parameter_assignments
    path += "/${temp[temp.length - 1]}";
    File file = File(path);

    file.createSync();

    Response response =
        await dio.download(url, path, onReceiveProgress: (received, total) {
      if (total != -1) {
        ///当前下载的百分比例
        log((received / total * 100).toStringAsFixed(0) + "%");
        if (onProgress != null) {
          onProgress(received, total);
        }
      }
    });
    if (response.statusCode == 200) {
      log('下载请求成功');
      if (onSuccess != null) {
        onSuccess();
      }
      return path;
    } else {
      return "";
    }
  }

  ///
  Future<T> requit<T>(String url) async {
    final response = await dio!.get<dynamic>(url);
    final _map = Map<String, dynamic>.from(response.data as Map);
    return _map as T;
  }

  /// 网络请求
  Future<T?> call<T>(
    String action, {
    Map<String, dynamic>? data,
    Map<dynamic, dynamic>? model,
    HttpMethod method = HttpMethod.get,
    bool? loading,
    bool? showTips,
    Function? success,
    Function? fail,
  }) async {
    String taskId = DateTime.now().millisecondsSinceEpoch.toString() +
        math.Random().nextInt(1000).toString();
    final extra = <String, dynamic>{};
    extra["taskId"] = taskId;
    Options callOptions = Options(extra: extra);

    /// 是否显示loading
    if (loading ?? true) {
      taskList.add(taskId);
      showLoading();
    }

    /// 基础api
    String url = Env().data.apiBaseUrl;

    /// 若action为方法，则是正常调用，若action为完整url，则认为是访问第三方网站，直接把返回值回调
    bool isNormal = true;

    /// action.startsWith 检测字符串是否为"http"开头
    if (action.startsWith("http")) {
      url = action;
      isNormal = false;
    } else {
      url += action;
    }

    data ??= <String, dynamic>{};
    if (model != null) {
      model.forEach((dynamic key, dynamic value) {
        if (value != null) {
          data![key.toString()] = value;
        }
      });
    }
    // data.forEach((key, dynamic value) {
    //   if (value == null) {
    //     data!.remove(key);
    //   }
    // });

    data.removeWhere((key, dynamic value) => value == null || value == "");

    late Response response;

    try {
      if (method == HttpMethod.get) {
        response = await dio!
            .get<dynamic>(url, queryParameters: data, options: callOptions);
      } else if (method == HttpMethod.post) {
        response = await dio!
            .post<dynamic>(url, queryParameters: data, options: callOptions);
      }
    } on DioError catch (error) {
      String errorStr = "";
      hideLoading();
      if (error.toString().contains("400001") ||
          error.toString().contains("403111")) {
        errorStr = "请先登录";
      } else if (error.type == DioErrorType.other) {
        errorStr = "无网络";
      } else if (error.type == DioErrorType.connectTimeout) {
        // 请求超时
        errorStr = "网络请求超时，请稍后重试";
      } else if (error.type == DioErrorType.receiveTimeout) {
        // 请求连接超时
        errorStr = "网络连接超时，请稍后重试";
      } else if (error.type == DioErrorType.response) {
        // 服务器错误
        errorStr = "服务器繁忙，请稍后重试";
      } else {
        errorStr = error.toString();
      }
      onError(msg: errorStr, fail: fail, showTips: showTips);

      hideLoading();

      return null;
    }

    if (taskList.contains(response.requestOptions.extra["taskId"].toString())) {
      taskList.remove(response.requestOptions.extra["taskId"].toString());
    }

    hideLoading();

    if (response.data is DioError) {
      onError(
          msg: response.data['message'] as String,
          fail: fail,
          showTips: showTips);
      return null;
    }

    /// 如果不是咱配置的域名，因为格式不合适，所以不解析，直接就返回了
    if (!isNormal) {
      if (response.data is String) {
        final _map = json.decode(response.data.toString()) as T;
        return _map;
      } else {
        final _map = Map<String, dynamic>.from(response.data as Map);
        return _map as T;
      }
    }

    // if (T.toString() == (ResultInfo).toString()) {
    //   ResultInfo info = ResultInfo();
    //   info.data = response.data["data"];
    //   info.result = response.data["result"] as bool;
    //   info.message = response.data['message'] as String;
    //   return info as T;
    // }

    final bool result = response.data["result"] as bool;
    if (result) {
      dynamic temp;
      try {
        if (response.data["data"] == null) {
          temp = null;
        } else if (<T>[] is List<int>) {
          temp = response.data["data"] as int;
        } else if (<T>[] is double) {
          temp = response.data["data"] as double;
        } else if (<T>[] is List<String>) {
          temp = response.data["data"] as String;
        } else if (<T>[] is List<bool>) {
          temp = response.data["data"] as bool;
        } else if (<T>[] is List<Map>) {
          temp = Map<String, dynamic>.from(response.data["data"] as Map);
        } else if (T.toString() == (ResultInfo).toString()) {
          ResultInfo info = ResultInfo();
          info.data = response.data["data"];
          info.result = response.data["result"] as bool;
          info.message = response.data['message'] as String;
          temp = info as T;
        } else {
          temp = JsonConvert.fromJsonAsT<T>(response.data["data"]);
        }
        onSuccess<T>(success, temp);
      } catch (error) {
        onError(msg: "数据解析失败", fail: fail, showTips: showTips);
        return null;
      }

      return temp as T;
    } else {
      onError(
          msg: response.data['message'] as String,
          fail: fail,
          showTips: showTips);
      return null;
    }
  }

  ///
  void onSuccess<T>(Function? success, dynamic t) {
    if (success != null) {
      success(t as T);
    }
  }

  ///
  void onError({required String msg, Function? fail, bool? showTips}) {
    if (showTips ?? true) {
      DSToast.show(text: msg);
    }
    if (fail != null) {
      fail(msg);
    }
  }

  /// 显示loading
  void showLoading() {
    if (Get.Get.context != null) {
      if (loading == null) {
        loading = Loading();
        showDialog<dynamic>(
          context: Get.Get.context!,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return loading!;
          },
        );
      }
    }
  }

  /// 隐藏loading
  void hideLoading() {
    if (Get.Get.context != null && loading != null && taskList.isEmpty) {
      loading!.hide(Get.Get.context!);
      loading = null;
    }
  }

  /// 拦截器
  void httpLog() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          final _isSignRegistered = Get.Get.isRegistered<SignController>();
          SignController? _signController;
          SignInResponseData? _sign;
          if (_isSignRegistered) {
            _signController = Get.Get.find<SignController>();
            _sign = _signController.signInData;
          }

          options.queryParameters["_app"] = AppConfig.industry;
          options.queryParameters["_client"] = AppConfig.client;
          options.queryParameters["_platform"] = AppConfig.platform;
          options.queryParameters["ssdid"] = randomNumeric(16);
          if (!options.path.contains('login') &&
              _sign != null &&
              _sign.principal != null) {
            // 参数
            options.queryParameters["nonce"] = randomNumeric(32);
            options.queryParameters["principalId"] = _sign.principalId;
            options.queryParameters["principal"] = _sign.principal;
            options.queryParameters["safety"] = _sign.safety ?? 'safety';
            options.queryParameters["timestamp"] =
                DateTime.now().millisecondsSinceEpoch.toString();

            // 排序
            final queryParametersSortedKeys = options.queryParameters.keys
                .toList()
              ..sort((a, b) => a.compareTo(b));
            final finalQueryParameters = <String, dynamic>{};
            String digestString = '';
            for (final key in queryParametersSortedKeys) {
              if (options.queryParameters[key] != null) {
                finalQueryParameters[key] = options.queryParameters[key];
                digestString += '$key${finalQueryParameters[key]}';
              }
            }
            options.queryParameters = finalQueryParameters;
            if (_signController!.decryptedSalt != null) {
              // 摘要
              final hmac = HMac(SHA256Digest(),
                  64) // for HMAC SHA-256, block length must be 64
                ..init(
                  KeyParameter(
                    UtilHelper.stringToBytes(_signController.decryptedSalt!),
                  ),
                );
              options.queryParameters["digest"] = HEX.encode(
                hmac.process(UtilHelper.stringToBytes(digestString)),
              );
            }
          }

          log("\n================================= 请求数据 =================================");
          log("method = ${options.method.toString()}");
          log("url = ${options.uri.toString()}");
          log("headers = ${options.headers}");
          log("requestTime = ${DateTime.now()}");
          if (options.method.toString() == "GET") {
            log("data = ${options.queryParameters}");
          } else {
            log("data = ${options.queryParameters}");
          }
          return handler.next(options);
        },
        onResponse: (
          Response response,
          ResponseInterceptorHandler handler,
        ) {
          log("\n================================= 响应数据开始 =================================");
          log("code = ${response.statusCode}");
          log("responseTime = ${DateTime.now()}");
          log("data = ${json.encode(response.data)}");
          log("================================= 响应数据结束 =================================\n");
          return handler.next(response);
        },
        onError: (DioError e, ErrorInterceptorHandler handler) {
          log("\n=================================错误响应数据 =================================");
          log("type = ${e.type}");
          log("message = ${e.message}");
          log("stackTrace = ${e.error}");
          log("\n");

          // hideLoading();
          return handler.next(e);
        },
        /*
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          final str = """
          ================================= 请求数据 =================================
          method = ${options.method.toString()}
          url = ${options.uri.toString()}
          headers = ${options.headers}
          data = ${options.method.toString() == "GET" ? options.queryParameters : options.data}
          """;
          log(str);
          return handler.next(options);
        },
        onResponse: (
          Response response,
          ResponseInterceptorHandler handler,
        ) {
          final str = """
          ================================= 响应数据开始 =================================
          code = ${response.statusCode}
          data = ${response.data}
          ================================= 响应数据结束 =================================
          """;
          printJson(str);
          return handler.next(response);
        },
        onError: (DioError e, ErrorInterceptorHandler handler) {
          final str = """
          =================================错误响应数据 =================================
          type = ${e.type}
          message = ${e.message}
          stackTrace = ${e.error}
          """;
          printJson(str);
          return handler.next(e);
        },

         */
      ),
    );
  }

  /// 单纯的Json格式输出打印
  void printJson(Object object) {
    const encoder = JsonEncoder.withIndent('  ');
    try {
      final encoderString = encoder.convert(object);
      debugPrint(encoderString);
    } catch (e) {
      log(e.toString());
    }
  }
}

class ResultInfo {
  bool? result;
  String? message;
  Object? data;
}
