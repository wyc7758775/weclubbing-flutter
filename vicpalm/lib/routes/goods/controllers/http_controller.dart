// import 'dart:convert';
// import 'package:com_weclubbing_vicpalm/constants/env.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart' as getX;
// import 'package:weclubbing_design/weclubbing_design.dart';
//
// enum HttpMethod { get, post, patch, delete }
//
// class HttpControl {
//   static HttpControl? _httpControl;
//   Dio? dio;
//   Options? options;
//
//   static HttpControl getInstance() {
//     if (_httpControl == null) {
//       _httpControl = new HttpControl();
//     }
//     return _httpControl!;
//   }
//
//   HttpControl() {
//     dio = new Dio();
//     dio!.options.connectTimeout = 20000;
//     dio!.options.receiveTimeout = 10000;
//   }
//
//   void get<T>(
//     String action, {
//     Map<String, Object>? data,
//     bool? loading,
//     CallBack? callBack,
//   }) async {
//     call<T>(
//       action,
//       data: data,
//       method: HttpMethod.get,
//       callBack: callBack,
//       loading: loading,
//     );
//   }
//
//   post<T>(
//     String action, {
//     Map<String, Object>? data,
//     bool? loading,
//     CallBack? callBack,
//   }) async {
//     call(
//       action,
//       data: data,
//       method: HttpMethod.post,
//       loading: loading,
//       callBack: callBack,
//     );
//   }
//
//   patch<T>(
//     String action, {
//     Map<String, Object>? data,
//     bool? loading,
//     CallBack? callBack,
//   }) async {
//     call(
//       action,
//       data: data,
//       method: HttpMethod.patch,
//       loading: loading,
//       callBack: callBack,
//     );
//   }
//
//   //上传文件
//   postFile<T>(String action,
//       {Map<String, Object>? data,
//       String? file,
//       List<String>? files,
//       bool? showLoading,
//       CallBack? callBack}) async {
//     if (showLoading ?? false) {
//       Loading.show();
//     }
//     if (data == null) {
//       data = Map();
//     }
//     if (file != null) {
//       List<String> temp = file.split("/");
//       String fileName = temp[temp.length - 1];
//       data["file"] = await MultipartFile.fromFile(file, filename: fileName);
//     } else if (files != null) {
//       data["files"] = files.map((file) async {
//         List<String> temp = file.split(".");
//         String fileName = temp[temp.length - 2] + temp[temp.length - 1];
//         var tempFile = await MultipartFile.fromFile(file, filename: fileName);
//         return tempFile;
//       }).toList();
//     }
//
//     FormData formData = new FormData.fromMap(data);
//
//     String url = BASE_URL;
//     if (action.startsWith("http")) {
//       url = action;
//     } else {
//       url += action;
//     }
//
//     await dio!.post(url, data: formData).then((res) {
//       var obj = res.data;
//
//       if (callBack != null && callBack.success != null) {
//         callBack.success!(obj);
//       }
//
//       if (showLoading ?? false) {
//         Loading.hide();
//       }
//     }).catchError((error) {
//       if (showLoading ?? false) {
//         Loading.hide();
//       }
//
//       print("error  " + error.toString());
//     });
//   }
//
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
//
//   Future<T>call<T>(
//     String action, {
//     Map<String, Object>? data,
//     HttpMethod method = HttpMethod.get,
//     bool? loading,
//     CallBack? callBack,
//     Function? fail,
//   }) async {
//     /// 是否显示loading
//     if (loading ?? false) {
//       showLoading();
//     }
//
//     /// 基础api
//     String url = Env().data.apiBaseUrl;
//
//     /// action.startsWith 检测字符串是否为"http"开头
//     if (action.startsWith("http")) {
//       url = action;
//     } else {
//       url += action;
//     }
//
//     if (data == null) {
//       data = Map();
//     }
//
//     // if (Global.token != null) {
//     //   Map<String, String> head = Map();
//     //   head["token"] = Global.token!;
//     //   BaseOptions options = dio!.options;
//     //   options.headers = head;
//     //   options.connectTimeout = 1200000;
//     //   options.receiveTimeout = 1200000;
//     //   options.sendTimeout = 1200000;
//     //   dio = new Dio(options);
//     // }
//
//     httpLog();
//
//     var successBack = (res) {
//       if (loading ?? false) {
//         hideLoading();
//       }
//
//       var code = res.data["error_code"];
//       if (code == 0) {
//         if (callBack != null) {
//           try {
//             if (callBack.success != null) {
//               if (T.toString() == (Map).toString()) {
//                 callBack.success!(res.data["result"]);
//               } else {
//                 T t = JsonConvert.fromJsonAsT(res.data["result"]);
//                 callBack.success!(t);
//               }
//             }
//           } catch (e) {
//             if (callBack.fail != null) callBack.fail!("类型转换失败");
//           }
//         }
//       } else {
//         if (code == 400001 || code == 403111) {
//           Navigator.push(getX.Get.context!,
//               MaterialPageRoute(builder: (context) => Login()));
//         }
//         if (callBack != null && callBack.fail != null) {
//           callBack.fail!(res.data["reason"]);
//         }
//       }
//     };
//
//     var errorBack = (error) {
//       print("error  " + error.toString());
//
//       String errorStr = "";
//
//       if (loading ?? false) {
//         hideLoading();
//       }
//
//       if (error.toString().contains("400001") ||
//           error.toString().contains("403111")) {
//         Navigator.push(getX.Get.context!,
//             MaterialPageRoute(builder: (context) => Login()));
//         errorStr = "请先登录";
//         // } else if (error.type == DioErrorType.DEFAULT) {
//         //   ToastUtil.show("无网络");
//       } else if (error.type == DioErrorType.connectTimeout) {
//         // 请求超时
//         errorStr = "网络请求超时，请稍后重试";
//       } else if (error.type == DioErrorType.receiveTimeout) {
//         // 请求连接超时
//         errorStr = "网络连接超时，请稍后重试";
//       } else if (error.type == DioErrorType.response) {
//         // 服务器错误
//         errorStr = "服务器繁忙，请稍后重试";
//       } else {
//         errorStr = error.toString();
//       }
//       if (callBack != null && callBack.fail != null) {
//         callBack.fail!("请先登录");
//       }
//     };
//
//     if (method == HttpMethod.get) {
//       await dio!
//           .get(url, queryParameters: data)
//           .then(successBack)
//           .catchError(errorBack)
//           .then((value) {
//         hideLoading();
//       });
//     } else if (method == HttpMethod.post) {
// //      FormData formData = FormData.fromMap(data);
//       await dio!
//           .post(url, data: data)
//           .then(successBack)
//           .catchError(errorBack)
//           .then((value) {
//         hideLoading();
//       });
//     } else if (method == HttpMethod.patch) {
//       // FormData formData = FormData.fromMap(data);
//       await dio!.patch(url, data: data).then(successBack).catchError(errorBack);
//     }
//   }
//
//   /// 显示loading
//   void showLoading() {
//
//   }
//
//   /// 隐藏loading
//   void hideLoading() {
//
//   }
//
//   /// 拦截器
//   void httpLog() {
//     dio!.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
//           print(
//               "\n================================= 请求数据 =================================");
//           print("method = ${options.method.toString()}");
//           print("url = ${options.uri.toString()}");
//           print("headers = ${options.headers}");
//           if (options.method.toString() == "GET") {
//             print("data = ${options.queryParameters}");
//           } else {
//             print("data = ${options.data}");
//           }
//           return handler.next(options);
//         },
//         onResponse: (
//           Response response,
//           ResponseInterceptorHandler handler,
//         ) {
//           print(
//               "\n================================= 响应数据开始 =================================");
//           print("code = ${response.statusCode}");
//           print("data = ${response.data}");
//           print(
//               "================================= 响应数据结束 =================================\n");
//           return handler.next(response);
//         },
//         onError: (DioError e, ErrorInterceptorHandler handler) {
//           print(
//               "\n=================================错误响应数据 =================================");
//           print("type = ${e.type}");
//           print("message = ${e.message}");
//           print("stackTrace = ${e.error}");
//           print("\n");
//           return handler.next(e);
//         },
//       ),
//     );
//   }
// }
//
// // typedef Success = void Function<T>({required T result,Map? extend});
// class CallBack<T> {
//   Function(T result)? success;
//
//   Function(String msg)? fail;
//
//   CallBack({required this.success, this.fail});
// }
