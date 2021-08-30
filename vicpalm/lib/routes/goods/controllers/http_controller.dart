import 'dart:convert';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as getX;
import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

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
  static HttpControl? _httpControl;

  ///
  Dio? dio;

  ///
  Options? options;

  ///
  static HttpControl getInstance() {
    _httpControl ??= HttpControl();
    return _httpControl!;
  }

  /// 构造
  HttpControl() {
    dio = Dio();
    dio!.options.connectTimeout = 50000;
    dio!.options.receiveTimeout = 20000;
  }

  Future<T?> get<T>(
    String action, {
    Map<String, Object>? data,
    bool? loading,
    Function? success,
    Function? fail,
  }) async {
    return call<T>(
      action,
      data: data,
      method: HttpMethod.get,
      loading: loading,
      success: success,
      fail: fail,
    );
  }

  /// post
  Future<T?> post<T>(
    String action, {
    Map<String, Object>? data,
    bool? loading,
    Function? success,
    Function? fail,
  }) async {
    return call<T>(
      action,
      data: data,
      method: HttpMethod.post,
      loading: loading,
      success: success,
      fail: fail,
    );
  }

  /// patch
  Future<T?> patch<T>(
    String action, {
    Map<String, Object>? data,
    bool? loading,
    Function? success,
    Function? fail,
  }) async {
    return call<T>(
      action,
      data: data,
      method: HttpMethod.patch,
      loading: loading,
      success: success,
      fail: fail,
    );
  }

  // //上传文件
  // postFile<T>(String action,
  //     {Map<String, Object>? data,
  //     String? file,
  //     List<String>? files,
  //     bool? showLoading,
  //     CallBack? callBack}) async {
  //   if (showLoading ?? false) {
  //     Loading.show();
  //   }
  //   if (data == null) {
  //     data = Map();
  //   }
  //   if (file != null) {
  //     List<String> temp = file.split("/");
  //     String fileName = temp[temp.length - 1];
  //     data["file"] = await MultipartFile.fromFile(file, filename: fileName);
  //   } else if (files != null) {
  //     data["files"] = files.map((file) async {
  //       List<String> temp = file.split(".");
  //       String fileName = temp[temp.length - 2] + temp[temp.length - 1];
  //       var tempFile = await MultipartFile.fromFile(file, filename: fileName);
  //       return tempFile;
  //     }).toList();
  //   }
  //
  //   FormData formData = new FormData.fromMap(data);
  //
  //   String url = BASE_URL;
  //   if (action.startsWith("http")) {
  //     url = action;
  //   } else {
  //     url += action;
  //   }
  //
  //   await dio!.post(url, data: formData).then((res) {
  //     var obj = res.data;
  //
  //     if (callBack != null && callBack.success != null) {
  //       callBack.success!(obj);
  //     }
  //
  //     if (showLoading ?? false) {
  //       Loading.hide();
  //     }
  //   }).catchError((error) {
  //     if (showLoading ?? false) {
  //       Loading.hide();
  //     }
  //
  //     print("error  " + error.toString());
  //   });
  // }

//   //下载文件
//   Future<String> downloadFile(String url, String path,
//       {Function? onProgress, Function? onSuccess, var token}) async {
//     Dio dio = Dio();
// //    dio.options.connectTimeout = 10000;
// //    dio.options.receiveTimeout = 10000;
// //    await dio.download(
// //        "https://raw.githubusercontent.com/xuelongqy/flutter_easyrefresh/master/art/pkg/EasyRefresh.apk",
// //        "/storage/emulated/0/AAAAAA.apk");
//
//     Response response =
//         await dio.download(url, path, onReceiveProgress: (received, total) {
//       if (total != -1) {
//         ///当前下载的百分比例
//         print((received / total * 100).toStringAsFixed(0) + "%");
//         if (onProgress != null) {
//           onProgress(received, total);
//         }
//       }
//     }, cancelToken: token);
//     if (response.statusCode == 200) {
//       print('下载请求成功');
//       if (onSuccess != null) {
//         onSuccess();
//       }
//       return path;
//     } else {
//       return "";
//     }
//   }

  ///
  Future<T?> requit<T>(String url) async {
    final response = await dio!.get<dynamic>(url);
    final _map = Map<String, dynamic>.from(response.data as Map);
    return _map as T;
  }

  /// 网络请求
  Future<T?> call<T>(
    String action, {
    Map<String, Object>? data,
    HttpMethod method = HttpMethod.get,
    bool? loading,
    Function? success,
    Function? fail,
  }) async {
    /// 是否显示loading
    if (loading ?? false) {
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

    data ??= {};

    // if (Global.token != null) {
    //   Map<String, String> head = Map();
    //   head["token"] = Global.token!;
    //   BaseOptions options = dio!.options;
    //   options.headers = head;
    //   options.connectTimeout = 1200000;
    //   options.receiveTimeout = 1200000;
    //   options.sendTimeout = 1200000;
    //   dio = new Dio(options);
    // }

    // httpLog();

    late Response response;

    try {
      if (method == HttpMethod.get) {
        response = await dio!.get<dynamic>(url, queryParameters: data);

        dynamic temp = response.data;
      } else if (method == HttpMethod.post) {
//      FormData formData = FormData.fromMap(data);
        response = await dio!.post<dynamic>(url, data: data);
      } else if (method == HttpMethod.patch) {
        // FormData formData = FormData.fromMap(data);
        response = await dio!.patch<dynamic>(url, data: data);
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
      if (fail != null) {
        fail(errorStr);
      }

      return null;
    }

    hideLoading();

    if (response.data is DioError) {
      if (fail != null) {
        fail(response.data['message'] as String);
      }
      return null;
    }

    if (!isNormal) {
      final _map = Map<String, dynamic>.from(response.data as Map);
      return _map as T;
    }

    final bool result = response.data["result"] as bool;
    T? t;
    if (result) {
      try {
        if (<T>[] is List<Map>) {
          final _map = Map<String, dynamic>.from(response.data["data"] as Map);
          if (success != null) {
            success(_map);
          }
          return _map as T;
        } else {
          t = JsonConvert.fromJsonAsT(response.data["data"]);
          if (success != null) {
            success(t);
          }
        }
      } catch (error) {
        if (fail != null) {
          fail(response.data['message'] as String);
        }
        t = null;
      }
      return t;
    } else {
      if (fail != null) {
        fail(response.data['message'] as String);
      }
      return null;
    }
  }

  /// 显示loading
  void showLoading() {}

  /// 隐藏loading
  void hideLoading() {}

  /// 拦截器
  void httpLog() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          print(
              "\n================================= 请求数据 =================================");
          print("method = ${options.method.toString()}");
          print("url = ${options.uri.toString()}");
          print("headers = ${options.headers}");
          if (options.method.toString() == "GET") {
            print("data = ${options.queryParameters}");
          } else {
            print("data = ${options.data}");
          }
          return handler.next(options);
        },
        onResponse: (
          Response response,
          ResponseInterceptorHandler handler,
        ) {
          print(
              "\n================================= 响应数据开始 =================================");
          print("code = ${response.statusCode}");
          print("data = ${response.data}");
          print(
              "================================= 响应数据结束 =================================\n");
          return handler.next(response);
        },
        onError: (DioError e, ErrorInterceptorHandler handler) {
          print(
              "\n=================================错误响应数据 =================================");
          print("type = ${e.type}");
          print("message = ${e.message}");
          print("stackTrace = ${e.error}");
          print("\n");
          return handler.next(e);
        },
      ),
    );
  }
}
