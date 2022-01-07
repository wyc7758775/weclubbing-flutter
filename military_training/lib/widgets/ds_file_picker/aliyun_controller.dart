// import 'dart:math';
// import 'dart:ui';
// import 'dart:convert';
// import 'package:crypto/crypto.dart';
//
// import 'package:aliyun_oss/aliyun_oss.dart';
// import 'package:dio/dio.dart' as ddd;
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:military_training/commons/styles/colors.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:wechat_assets_picker/wechat_assets_picker.dart';
// import 'package:wechat_camera_picker/wechat_camera_picker.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
//
// import 'ds_file_picker.dart';
//
// /// 阿里云控制器
// class AliyunController {
//   static final AliyunController _instance = AliyunController._internal();
//
//   /// 工厂
//   factory AliyunController() {
//     return _instance;
//   }
//
//   /// 构造
//   AliyunController._internal();
//
//   /// 上传
//   void upload(String path, AliyunListener listener) {
//     final temp = path.split(".");
//
//     final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
//         Random().nextInt(1000).toString() +
//         "." +
//         temp[temp.length - 1];
//
//     final _item = AliyunOssUploaderItem(path: path);
//
//     AliyunOssUpload().taskMap[_item.uploadId] = listener;
//
//     listener.onCreate(_item.uploadId);
//
//     final request = AliyunOssUploadRequest(
//       uploadId: _item.uploadId,
//       bucketName: _item.bucketName,
//       objectKey: _item.getUploadPath(),
//       filePath: _item.path!,
//     );
//
//     AliyunOssUpload().upload(request);
//   }
//
//   ///
//   void pickerFile(
//       {required BuildContext context,
//       FileType fileType = FileType.image,
//       PickerType pickerType = PickerType.all,
//       int max = 9,
//       AliyunListener? listener,
//       Function(List<FileInfo> path)? pickBack}) async {
//     Map<Permission, PermissionStatus> statuses = await [
//       Permission.camera,
//       Permission.storage,
//     ].request();
//
//     if (statuses[Permission.camera] == PermissionStatus.granted &&
//         statuses[Permission.storage] == PermissionStatus.granted) {
//       if (fileType == FileType.file || fileType == FileType.sound) {
//       } else {
//         Get.bottomSheet<dynamic>(Container(
//           height: (pickerType == PickerType.all ? 45 * 3 : 45 * 2) +
//               MediaQueryData.fromWindow(window).padding.bottom,
//           decoration: BoxDecoration(
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
//             color: DSColors.white,
//           ),
//           child: Column(
//             children: [
//               if (pickerType == PickerType.camera ||
//                   pickerType == PickerType.all)
//                 DSTouchable(
//                     onPress: () {
//                       _pickerCamera(context, listener, pickBack);
//                     },
//                     child: Container(
//                       height: 45,
//                       decoration: BoxDecoration(
//                           border: Border(
//                               bottom: BorderSide(color: DSColors.color_E5))),
//                       child: Center(
//                         child: Text(
//                           "拍摄",
//                           style: TextStyle(color: DSColors.black3),
//                         ),
//                       ),
//                     )),
//               if (pickerType == PickerType.gallery ||
//                   pickerType == PickerType.all)
//                 DSTouchable(
//                     onPress: () {
//                       _pickerGallery(
//                           context, fileType, max, listener, pickBack);
//                     },
//                     child: Container(
//                       height: 45,
//                       decoration: BoxDecoration(
//                           border: Border(
//                               bottom: BorderSide(color: DSColors.color_E5))),
//                       child: Center(
//                         child: Text("相册",
//                             style: TextStyle(color: DSColors.black3)),
//                       ),
//                     )),
//               DSTouchable(
//                   child: SizedBox(
//                 height: 45,
//                 child: Center(
//                   child: Text("取消", style: TextStyle(color: DSColors.black3)),
//                 ),
//               )),
//             ],
//           ),
//         ));
//       }
//     }
//   }
//
//   ///
//   void _pickerCamera(BuildContext context, AliyunListener? listener,
//       Function(List<FileInfo> path)? pickBack) async {
//     final entity = await CameraPicker.pickFromCamera(context);
//     Get.back<dynamic>();
//     if (entity != null) {
//       final file = await entity.file;
//       if (file != null) {
//         List<FileInfo> files = [];
//         final info = FileInfo(state: 0, path: file.path);
//         files.add(info);
//         upload(
//             file.path,
//             AliyunListener(
//                 onCreate: (String taskId) {
//                   info.uploadId = taskId;
//                 },
//                 onProgress: (String uploadId, int done, int total) {
//                   for (final temp in files) {
//                     if (temp.uploadId == uploadId) {
//                       temp.state = 1;
//                       temp.progress = done.toDouble() / total.toDouble() * 100;
//                       if (pickBack != null) {
//                         pickBack(files);
//                       }
//                     }
//                   }
//                 },
//                 onSuccess: (String uploadId, String url, String objectKey) {
//                   for (final temp in files) {
//                     if (temp.uploadId == uploadId) {
//                       temp.state = 0;
//                       temp.url = url;
//                       if (pickBack != null) {
//                         pickBack(files);
//                       }
//                     }
//                   }
//                   // if (url.isNotEmpty) {
//                   //   if (pickBack != null) {
//                   //     pickBack([url]);
//                   //   }
//                   // }
//                 },
//                 onError: (String uploadId, String error) {}));
//       }
//     }
//   }
//
//   ///
//   void _pickerGallery(BuildContext context, FileType type, int max,
//       AliyunListener? listener, Function(List<FileInfo> path)? pickBack) async {
//     final List<AssetEntity>? assets = await AssetPicker.pickAssets(
//       context,
//       maxAssets: max,
//       requestType: type == FileType.image
//           ? RequestType.image
//           : type == FileType.video
//               ? RequestType.video
//               : RequestType.all,
//       specialPickerType: SpecialPickerType.wechatMoment,
//     );
//
//     Get.back<dynamic>();
//
//     List<String> pathList = [];
//     List<FileInfo> files = [];
//     for (final element in (assets ?? <AssetEntity>[])) {
//       final file = await element.file;
//       if (file != null) {
//         /*
//         await initBase();
//
//         uploadFile(
//           file: file,
//           callback: (dynamic temp) {},
//         );
//
//          */
//
//         // pathList.add(file.path);
//         final info = FileInfo(state: 0, path: file.path);
//         files.add(info);
//         if (pickBack != null) {
//           pickBack(files);
//         }
//         upload(
//             file.path,
//             AliyunListener(
//                 onCreate: (String taskId) {
//                   info.uploadId = taskId;
//                 },
//                 onProgress: (String uploadId, int done, int total) {
//                   for (final temp in files) {
//                     if (temp.uploadId == uploadId) {
//                       temp.state = 1;
//                       temp.progress = done.toDouble() / total.toDouble() * 100;
//                       if (pickBack != null) {
//                         pickBack(files);
//                       }
//                     }
//                   }
//                 },
//                 onSuccess: (String uploadId, String url, String objectKey) {
//                   for (final temp in files) {
//                     if (temp.uploadId == uploadId) {
//                       temp.state = 0;
//                       temp.url = url;
//                       if (pickBack != null) {
//                         pickBack(files);
//                       }
//                     }
//                   }
//                   // if (url.isNotEmpty) {
//                   //   if (pickBack != null) {
//                   //     pickBack([url]);
//                   //   }
//                   // }
//                 },
//                 onError: (String uploadId, String error) {}));
//         // if (listener != null) {
//         //   upload(file.path, listener);
//         // } else {}
//
//       }
//     }
//     // if (pickBack != null && pathList.isNotEmpty) {
//     //   pickBack(pathList);
//     // }
//   }
//
//   /*
//   void multipartUpload(String path, AliyunListener listener) {
//     final temp = path.split(".");
//     final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
//         Random().nextInt(1000).toString() +
//         "." +
//         temp[temp.length - 1];
//     final bucketObject = "";
//     AliyunOosPro.multipartUpload(
//         path: path,
//         fileName: fileName,
//         bucketObject: bucketObject,
//         bucket: bucket,
//         listener: listener);
//   }
//
//    */
//
//   /*
//   void download(String url, String path, AliyunListener listener) {
//     final temp = url.split(".");
//     final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
//         Random().nextInt(1000).toString() +
//         "." +
//         temp[temp.length - 1];
//     final objectKey = url.substring(getBaseUrl(bucket).length, url.length);
//
//     path += "/" + fileName;
//     AliyunOosPro.download(
//         path: path, bucket: bucket, objectKey: objectKey, listener: listener);
//   }
//
//    */
//
//   /// 取消
//   void cancel(String taskId) {
//     if (AliyunOssUpload().taskMap[taskId] == null) {
//       return;
//     }
//
//     final result = AliyunOssBaseRequest(uploadId: taskId);
//     AliyunOssUpload().cancelUpload(result).then((value) {
//       AliyunOssUpload().taskMap.remove(taskId);
//     });
//   }
//
//   static String ossAccessKeyId = 'ossAccessKeyId';
//
//   static String ossAccessKeySecret = 'ossAccessKeySecret';
//
//   static String securityToken = "";
//
//   // oss设置的bucket的名字
//   static String bucket = 'weclubbing';
//   // 发送请求的url,根据你自己设置的是哪个城市的
//   static String url = 'https://$bucket.oss-cn-shenzhen.aliyuncs.com';
//
//   static Future<void> initBase() async {
//     String url = Env().data.apiBaseUrl;
//     final temp = await HttpControl().get<Map>(url + "/remote/oss/sts/url");
//
//     // final temp = json.decode(str!) as Map;
//
//     // final temp = await ApiClient().getResult<Map>(path: "/remote/oss/sts/url");
//
//     if (temp != null) {
//       ossAccessKeyId = temp["AccessKeyId"].toString();
//       ossAccessKeySecret = temp["AccessKeySecret"].toString();
//       securityToken = temp["SecurityToken"].toString();
//     }
//   }
//
//   // 过期时间
//   static String expiration = '2025-01-01T12:00:00.000Z';
//
//   static Future<String> uploadFile(
//       {required File file,
//       String rootDir = '',
//       String? fileType,
//       required Function callback,
//       Function? onSendProgress}) async {
//     String policyText =
//         '{"expiration": "$expiration","conditions": [{"bucket": "$bucket" },["content-length-range", 0, 1048576000]]}';
//
//     // 获取签名
//     String signature = getSignature(policyText);
//
//     ddd.BaseOptions options = ddd.BaseOptions();
//     options.responseType = ddd.ResponseType.plain;
//
//     //创建dio对象
//     ddd.Dio dio = ddd.Dio(options);
//     // 生成oss的路径和文件名我这里目前设置的是moment/20201229/test.mp4
//     String pathName = '${getRandom(12)}.${fileType ?? getFileType(file.path)}';
//
//     Map<String, dynamic> params = <String, dynamic>{
//       'key': pathName,
//       'policy': getSplicyBase64(policyText),
//       'OSSAccessKeyId': ossAccessKeyId,
//       'success_action_status': '200', //让服务端返回200，不然，默认会返回204
//       'signature': signature,
//       'contentType': 'multipart/form-data',
//       'x-oss-security-token': securityToken,
//       'file': ddd.MultipartFile.fromFileSync(file.path),
//     };
//
//     // 请求参数的form对象
//     ddd.FormData data = ddd.FormData.fromMap(params);
//
//     ddd.Response response;
//     ddd.CancelToken uploadCancelToken = ddd.CancelToken();
//     callback(uploadCancelToken);
//
//     try {
//       // 发送请求
//       response = await dio
//           .post<dynamic>(url, data: data, cancelToken: uploadCancelToken,
//               onSendProgress: (int count, int data) {
//         // print("$count    $data      ${count / data}");
//         if (onSendProgress != null) {
//           onSendProgress(count, data);
//         }
//       });
//       // 成功后返回文件访问路径
//       print('$url/$pathName');
//       return '$url/$pathName';
//     } catch (e) {
//       print(e);
//     }
//     return "";
//   }
//
//   /*
//   * 生成固定长度的随机字符串
//   * */
//   static String getRandom(int num) {
//     String alphabet = 'qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM';
//     String left = '';
//     for (var i = 0; i < num; i++) {
// //    right = right + (min + (Random().nextInt(max - min))).toString();
//       left = left + alphabet[Random().nextInt(alphabet.length)];
//     }
//     return left;
//   }
//
//   /*
//   * 根据图片本地路径获取图片名称
//   * */
//   static String getImageNameByPath(String filePath) {
//     // ignore: null_aware_before_operator
//     return filePath.substring(filePath.lastIndexOf("/") + 1, filePath.length);
//   }
//
//   /**
//    * 获取文件类型
//    */
//   static String getFileType(String path) {
//     print(path);
//     List<String> array = path.split('.');
//     return array[array.length - 1];
//   }
//
//   /// 获取日期
//   static String getDate() {
//     DateTime now = DateTime.now();
//     return '${now.year}${now.month}${now.day}';
//   }
//
//   // 获取plice的base64
//   static String getSplicyBase64(String policyText) {
//     //进行utf8编码
//     List<int> policyText_utf8 = utf8.encode(policyText);
//     //进行base64编码
//     String policy_base64 = base64.encode(policyText_utf8);
//     return policy_base64;
//   }
//
//   /// 获取签名
//   static String getSignature(String policyText) {
//     //进行utf8编码
//     List<int> policyText_utf8 = utf8.encode(policyText);
//     //进行base64编码
//     String policy_base64 = base64.encode(policyText_utf8);
//     //再次进行utf8编码
//     List<int> policy = utf8.encode(policy_base64);
//     //进行utf8 编码
//     List<int> key = utf8.encode(ossAccessKeySecret);
//     //通过hmac,使用sha1进行加密
//     List<int> signature_pre = Hmac(sha1, key).convert(policy).bytes;
//     //最后一步，将上述所得进行base64 编码
//     String signature = base64.encode(signature_pre);
//     return signature;
//   }
// }
