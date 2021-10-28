/// create by 韦斌 on 2021/10/27 20:12
/// 说明: 留档保存
// import 'dart:convert';
//
// import 'package:aliyun_oss/aliyun_oss.dart';
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/services/profit_service.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
// import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
// import 'package:flutter/material.dart';
// import 'package:photo_manager/photo_manager.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_helper/weclubbing_helper.dart';
//
// /// create by 韦斌 on 2021/8/16 17:20
// /// 说明: 资质认证控制器
// class CertificationController extends GetxController
//     with PromoteService, ProfitService {
//   /// 初始化
//   CertificationController();
//
//   /// 阿里云控制器
//   late AliyunOssUploaderController _aliyunOssUploaderController;
//
//   /// oss上传控制器
//   final List<AliyunOssUploaderController> controller =
//       List.generate(4, (index) {
//     return AliyunOssUploaderController(
//       pickAssetsProps: const AliyunOssUploaderPickAssetsProps(
//         requestType: RequestType.image,
//       ),
//     );
//   });
//
//   /// 初始化
//   @override
//   void onInit() {
//     super.onInit();
//     init();
//   }
//
//   /// 初始化控制器
//   Future<void> init() async {
//     _aliyunOssUploaderController = AliyunOssUploaderController(
//       onAliyunUploadSuccess: (success) {
//         if (success.url != null) {
//           handleScanBankcard(url: success.url!);
//         }
//       },
//       onAliyunUploading: (value) {
//         print('print 16:21: ${value.progress}');
//       },
//     );
//     AliyunOssUpload().addUploadListener(_aliyunOssUploaderController);
//
//     Future.delayed(Duration.zero, () {
//       getCertLists();
//     });
//   }
//
//   /// 营业执照
//   final _license = "".obs;
//
//   /// 获取营业执照
//   String get license => _license.value;
//
//   /// 设置营业执照
//   set license(String value) {
//     _license(value);
//   }
//
//   /// ----------
//   /// 营业执照
//   /// ----------
//
//   /// 营业执照统一信用码
//   final _licenseNum = "".obs;
//
//   /// 获取营业执照统一信用码
//   String get licenseNum => _licenseNum.value;
//
//   /// 设置营业执照统一信用码
//   set licenseNum(String value) {
//     _licenseNum(value);
//   }
//
//   /// ----------
//   /// 法人/经营者信息
//   /// ----------
//
//   /// 有效期
//   final _validST = "".obs;
//
//   /// 获取有效期
//   String get validST => _validST.value;
//
//   /// 设置有效期
//   set validST(String value) {
//     _validST(value);
//   }
//
//   /// 有效期
//   final _validET = "".obs;
//
//   /// 获取有效期
//   String get validET => _validET.value;
//
//   /// 设置有效期
//   set validET(String value) {
//     _validET(value);
//   }
//
//   /// 身份证正面
//   final _idCardFront = "".obs;
//
//   /// 获取身份证正面
//   String get idCardFront => _idCardFront.value;
//
//   /// 设置身份证正面
//   set idCardFront(String value) {
//     _idCardFront(value);
//   }
//
//   /// 身份证反面
//   final _idCardBack = "".obs;
//
//   /// 获取身份证反面
//   String get idCardBack => _idCardBack.value;
//
//   /// 设置身份证反面
//   set idCardBack(String value) {
//     _idCardBack(value);
//   }
//
//   /// 身份证名字
//   final _idCardName = "".obs;
//
//   /// 获取身份证名字
//   String get idCardName => _idCardName.value;
//
//   /// 设置身份证名字
//   set idCardName(String value) {
//     _idCardName(value);
//   }
//
//   /// 身份证号码
//   final _idCardNumber = "".obs;
//
//   /// 获取身份证号码
//   String get idCardNumber => _idCardNumber.value;
//
//   /// 设置身份证号码
//   set idCardNumber(String value) {
//     _idCardNumber(value);
//   }
//
//   /// ----------
//   /// 绑定法人/委托代理人银行卡
//   /// ----------
//
//   /// 持卡人姓名
//   final _bankCardName = "".obs;
//
//   /// 获取持卡人姓名
//   String get bankCardName => _bankCardName.value;
//
//   /// 设置持卡人姓名
//   set bankCardName(String value) {
//     _bankCardName(value);
//   }
//
//   /// 身份证号码
//   final _bankCardIdCardNum = "".obs;
//
//   /// 获取身份证号码
//   String get bankCardIdCardNum => _bankCardIdCardNum.value;
//
//   /// 设置身份证号码
//   set bankCardIdCardNum(String value) {
//     _bankCardIdCardNum(value);
//   }
//
//   /// 银行卡卡号
//   final _bankCardNum = "".obs;
//
//   /// 获取银行卡卡号
//   String get bankCardNum => _bankCardNum.value;
//
//   /// 设置银行卡卡号
//   set bankCardNum(String value) {
//     _bankCardNum(value);
//   }
//
//   /// 银行卡识别oss链接
//   final _bankCardNumOssLink = "".obs;
//
//   /// 获取银行卡识别oss链接
//   String get bankCardNumOssLink => _bankCardNumOssLink.value;
//
//   /// 设置银行卡识别oss链接
//   set bankCardNumOssLink(String value) {
//     _bankCardNumOssLink(value);
//   }
//
//   /// 银行预留手机号
//   final _bankCardPhone = "".obs;
//
//   /// 获取银行预留手机号
//   String get bankCardPhone => _bankCardPhone.value;
//
//   /// 设置银行预留手机号
//   set bankCardPhone(String value) {
//     _bankCardPhone(value);
//   }
//
//   /// ----------
//   /// 授权委托书
//   /// ----------
//
//   /// 授权书
//   final _authorization = "".obs;
//
//   /// 获取授权书
//   String get authorization => _authorization.value;
//
//   /// 设置授权书
//   set authorization(String value) {
//     _authorization(value);
//   }
//
//   /// 授权日期
//   final _authorizationDate = DateTime.now().obs;
//
//   /// 获取授权日期
//   DateTime get authorizationDate => _authorizationDate.value;
//
//   /// 设置授权日期
//   set authorizationDate(DateTime value) {
//     _authorizationDate(value);
//   }
//
//   /// 统一信用码关联账号
//   final _creditCodeRelated = GetCountCreditCodeResponseData().obs;
//
//   /// 获取统一信用码关联账号
//   GetCountCreditCodeResponseData get creditCodeRelated =>
//       _creditCodeRelated.value;
//
//   /// 设置统一信用码关联账号
//   set creditCodeRelated(GetCountCreditCodeResponseData value) {
//     _creditCodeRelated(value);
//   }
//
//   /// *****************
//   /// 新版输入框控制器
//   /// *****************
//
//   /// 输入框控制器，一般用于获取文本、修改文本等
//   final TextEditingController inputController = TextEditingController();
//
//   /// 统一信用代码
//   final TextEditingController licenseNumController = TextEditingController();
//
//   /// 法人/运营者信息
//   final operatorsInfo = [
//     TextEditingController(),
//     TextEditingController(),
//   ];
//
//   /// 绑定法人/委托人代理人银行卡
//   final operatorsBank = [
//     TextEditingController(),
//     TextEditingController(),
//     TextEditingController(),
//     TextEditingController(),
//   ];
//
//   /// 获取用户验证清单
//   Future<void> getCertLists() async {
//     try {
//       final result = await getCertList();
//
//       if (result != null) {
//         final int index = result.indexWhere((e) => e.type == "license");
//
//         if (index != -1) {
//           operatorsInfo[0].text = result[index].corpName ?? "";
//           operatorsInfo[1].text = result[index].corpIdCard ?? "";
//
//           _idCardName(result[index].corpName ?? "");
//
//           /// 有效期
//           _validST(DateTime.fromMillisecondsSinceEpoch(
//                   result[index].corpValidST ?? 0)
//               .format(format: "yyyy-MM-dd"));
//
//           _validET(DateTime.fromMillisecondsSinceEpoch(
//                   result[index].corpValidET ?? 0)
//               .format(format: "yyyy-MM-dd"));
//
//           _authorizationDate(DateTime.fromMillisecondsSinceEpoch(
//               result[index].authorizationDate ?? 0));
//
//           _idCardNumber(result[index].corpIdCard ?? "");
//
//           if (result[index].url != null) {
//             licenseNumController.text = result[index].url!;
//             _licenseNum(result[index].url);
//             await getCountCreditCode(
//               creditCode: result[index].url!,
//             ).then((value) {
//               if (value != null) {
//                 _creditCodeRelated(value);
//               }
//             });
//           }
//
//           if (result[index].bankCardData != null) {
//             operatorsBank[0].text = result[index].bankCardData?.name ?? "";
//             operatorsBank[1].text = result[index].bankCardData?.idCard ?? "";
//             operatorsBank[2].text = result[index].bankCardData?.bankCard ?? "";
//             operatorsBank[3].text = result[index].bankCardData?.phone ?? "";
//
//             _bankCardName(result[index].bankCardData?.name ?? "");
//             _bankCardIdCardNum(result[index].bankCardData?.idCard ?? "");
//             _bankCardNum(result[index].bankCardData?.bankCard ?? "");
//             _bankCardPhone(result[index].bankCardData?.phone ?? "");
//           }
//
//           /// 身份证正反面
//           if (result[index].corpIdCardPic != null) {
//             final List temp = json.decode(result[index].corpIdCardPic!) as List;
//             if (temp.isNotEmpty && temp[0] != null) {
//               _idCardFront(temp[0].toString());
//               controller[1].assignAll([
//                 AliyunOssUploaderItem(
//                   url: temp[0].toString(),
//                   status: DSUploaderStatus.successed,
//                 )
//               ]);
//             }
//             if (temp.isNotEmpty && temp[1] != null) {
//               _idCardBack(temp[1].toString());
//               controller[2].assignAll([
//                 AliyunOssUploaderItem(
//                   url: temp[0].toString(),
//                   status: DSUploaderStatus.successed,
//                 )
//               ]);
//             }
//           }
//
//           /// 营业执照和授权委托书
//           if (result[index].urls != null) {
//             try {
//               print('print 10:04: ${result[index].urls}');
//               final List temp = json.decode(result[index].urls!) as List;
//               if (temp.isNotEmpty && temp[0] != null) {
//                 _license(temp[0].toString());
//                 controller[0].assignAll([
//                   AliyunOssUploaderItem(
//                     url: temp[0].toString(),
//                     status: DSUploaderStatus.successed,
//                   )
//                 ]);
//               }
//               if (temp.isNotEmpty && temp[1] != null) {
//                 _authorization(temp[1].toString());
//                 controller[3].assignAll([
//                   AliyunOssUploaderItem(
//                     url: temp[1].toString(),
//                     status: DSUploaderStatus.successed,
//                   )
//                 ]);
//               }
//             } catch (error, stackTrace) {
//               Logger().debug(
//                 '转化营业执照和授权委托书错误',
//                 error: error,
//                 stackTrace: stackTrace,
//               );
//             }
//           }
//         }
//       }
//     } catch (error, stackTrace) {
//       Logger().debug(
//         'getMerchantBankCards',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//   }
//
//   /// 获取统计信用号绑定次数
//   Future<void> getCountCreditCodes({
//     required String creditCode,
//   }) async {
//     try {
//       final _result = await getCountCreditCode(
//         creditCode: creditCode,
//       );
//
//       if (_result != null) {
//         _creditCodeRelated(_result);
//       }
//     } catch (error, stackTrace) {
//       Logger().debug(
//         'getCountCreditCodes',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//   }
//
//   /// 处理轻提示
//   bool? handleToastShow({
//     required String field,
//     String? text,
//   }) {
//     if (field.isEmpty) {
//       DSToast.show(text: text);
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   /// 提交资质认证信息
//   Future<bool> createSubmit() async {
//     if (license.isEmpty) {
//       DSToast.show(text: "请上传营业执照");
//       return false;
//     }
//     if (licenseNum.isEmpty) {
//       DSToast.show(text: "请输入统一信用代码");
//       return false;
//     }
//     if (idCardName.isEmpty) {
//       DSToast.show(text: "请输入法人身份证姓名");
//       return false;
//     }
//     if (idCardNumber.isEmpty) {
//       DSToast.show(text: "请输入法人身份证号码");
//       return false;
//     }
//     if (!Regular.isIdCard(idCardNumber)) {
//       DSToast.show(text: "法人身份证号码格式不合法");
//       return false;
//     }
//
//     if (idCardFront.isEmpty) {
//       DSToast.show(text: "请上传身份证国徽面");
//       return false;
//     }
//     if (bankCardName.isEmpty) {
//       DSToast.show(text: "请输入持卡人姓名");
//       return false;
//     }
//     if (bankCardIdCardNum.isEmpty) {
//       DSToast.show(text: "请输入身份证号");
//       return false;
//     }
//     if (!Regular.isIdCard(bankCardIdCardNum)) {
//       DSToast.show(text: "身份证号码格式不合法");
//       return false;
//     }
//     if (bankCardPhone.isEmpty) {
//       DSToast.show(text: "请输入手机号码");
//       return false;
//     }
//     // const String num = "185939977899";
//     // if (!Regular.isChinaPhoneLegal(num)) {
//     //   DSToast.show(text: "银行预留手机号码不合法");
//     //   return false;
//     // }
//     if (!Regular.isChinaPhoneLegal(bankCardPhone)) {
//       DSToast.show(text: "银行预留手机号码不合法");
//       return false;
//     }
//     if (authorization.isEmpty) {
//       DSToast.show(text: "请上传授权委托书");
//       return false;
//     }
//
//     final Map<String, String> params = <String, String>{};
//     final List<String> licenseUrls = [];
//     if (license != "") {
//       licenseUrls.add(license);
//       if (authorization != "") {
//         licenseUrls.add(authorization);
//       }
//     }
//     params["corpName"] = idCardName;
//     params["corpIdCard"] = idCardNumber;
//     params["corpIdCardPic"] = json.encode([idCardFront, idCardBack]);
//     params["corpValidST"] = validST;
//     params["corpValidET"] = validET;
//     params["authorizationDate"] =
//         authorizationDate.format(format: "yyyy-MM-dd");
//     params["url"] = licenseNum;
//     params["urls"] = json.encode(licenseUrls);
//     params["name"] = bankCardName;
//     params["idCard"] = bankCardIdCardNum;
//     params["bankCard"] = bankCardNum;
//     params["phone"] = bankCardPhone;
//
//     try {
//       final _result = await certSave(
//         items: 'licenseAndBank',
//         licenseAndBank: json.encode(params),
//       );
//
//       if (_result != null && _result.result && _result.data != null) {
//         return true;
//       }
//       DSToast.show(text: _result?.message ?? "提交认证失败!");
//     } catch (error, stackTrace) {
//       Logger().debug(
//         'createSubmit',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//
//     return false;
//   }
//
//   /// 处理银行卡识别 0: 人像面 1: 国徽面
//   Future<void> handleScanIdCard({
//     required String url,
//     int configure = 0,
//   }) async {
//     if (configure == 1) {
//       _validST("");
//       _validET("");
//     } else if (configure == 0) {
//       _idCardName("");
//       _idCardNumber("");
//     }
//     final _result = await scanIdCard(url: url, configure: configure);
//
//     if (_result.startDate != null) {
//       if (configure == 1) {
//         _validST(DateTime.parse(_result.startDate ?? "")
//             .format(format: "yyyy-MM-dd"));
//         _validET(
//             DateTime.parse(_result.endDate ?? "").format(format: "yyyy-MM-dd"));
//       } else {
//         _idCardName(_result.name ?? "");
//         _idCardNumber(_result.num ?? "");
//       }
//     }
//   }
//
//   /// 处理银行卡识别
//   Future<void> handleScanBankcard({
//     required String url,
//   }) async {
//     final _result = await scanBankcard(url: url);
//   }
//
//   /// 处理阿里云上传
//   Future<void> handleOssUpload({required List<AssetEntity> entityList}) async {
//     final _list = <AliyunOssUploaderItem>[];
//     if (entityList.isNotEmpty) {
//       for (final AssetEntity entity in entityList) {
//         await entity.originFile.then((value) {
//           _list.add(
//             AliyunOssUploaderItem(
//               // data: entity.thumbData,
//               path: value!.path,
//               // isImage: _isImage,
//               // isAudio: _isAudio,
//               // isVideo: _isVideo,
//               // objectKey: value.path.split('/').last,
//               asset: entity,
//             ),
//           );
//         });
//       }
//     }
//     _aliyunOssUploaderController.addAll(_list);
//   }
//
//   @override
//   void dispose() {
//     AliyunOssUpload().removeUploadListener(_aliyunOssUploaderController);
//     _aliyunOssUploaderController.dispose();
//     super.dispose();
//   }
// }
