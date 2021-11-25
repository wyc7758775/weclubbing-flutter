import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/temporary_card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class EditTemporaryCardController extends GetxController
    with AddressBook, UserService, TemporaryCardService {
  /// 初始化
  EditTemporaryCardController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 临时名片控制器
  final _temporaryCardController = Get.find<TemporaryCardController>();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  /// 临时名片信息
  final _itemInfo = GetTemporaryClerkResponseDataList().obs;

  /// 获取临时名片信息
  GetTemporaryClerkResponseDataList get itemInfo => _itemInfo.value;

  /// 设置临时名片信息
  set itemInfo(GetTemporaryClerkResponseDataList value) {
    _itemInfo(value);
  }

  /// 头像
  final _headImg = "".obs;

  /// 获取头像
  String get headImg => _headImg.value;

  /// 设置头像
  set headImg(String value) {
    _headImg(value);
  }

  /// 头像-临时上传列表
  final _headImgOssInfo = FileInfo(state: 0).obs;

  /// 获取头像-临时上传列表
  FileInfo get headImgOssInfo => _headImgOssInfo.value;

  /// 设置头像-临时上传列表
  set headImgOssInfo(FileInfo value) {
    _headImgOssInfo(value);
  }

  /// 输入框控制器，一般用于获取文本、修改文本等
  final TextEditingController addAddrInput = TextEditingController();

  /// 个人信息
  final personalInfo = List.generate(3, (index) => TextEditingController());

  /// 个人信息
  final companyInfo = List.generate(3, (index) => TextEditingController());

  /// 省
  final pname = "".obs;

  /// 市
  final cityname = "".obs;

  /// 区
  final adname = "".obs;

  /// 添加临时名片地址
  final _addAddr = "".obs;

  /// 获取添加临时名片地址
  String get addAddr => _addAddr.value;

  /// 设置添加临时名片地址
  set addAddr(String value) {
    _addAddr(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    if (info.isNotEmpty) {
      if (info["item"] != null) {
        final item = info["item"] as GetTemporaryClerkResponseDataList;
        itemInfo = item;
        headImg = item.headimg ?? "";
        personalInfo[0].text = item.name ?? "";
        personalInfo[1].text = item.phone ?? "";
        personalInfo[2].text = item.wx ?? "";
        companyInfo[0].text = item.company ?? "";
        companyInfo[1].text = item.position ?? "";
        companyInfo[2].text = item.addr ?? "";
      }
    }
  }

  /// 上传图片到oss
  Future<void> createOssStsUploadWithFile(
    List<AssetEntity>? assets, {
    String? type,
  }) async {
    if (type == "image") {
      // _pictureAlbumList.assignAll(assets!.toList());
    } else if (type == "video") {
      // _videoResourceList.assignAll(assets!.toList());
    }
    // _businessPartController.bgImgList.assignAll(assets!.toList());
    // _assetEntityList(assets);
    // _isAssetEntity(true);
    // final cancel = DSOverlay.showLoading();
    // assets ?? cancel();
    for (final AssetEntity entity in assets!) {
      //   /// 不能小于5秒或者大于5分钟
      //   if (entity.duration < 5 || entity.duration > 300) {
      //     return;
      //   }
      // _assetEntity(entity);
      await entity.originFile.then(
        (value) async {
          AliyunController().upload(
            value!.path,
            AliyunListener(
              onError: (String uploadId, String error) {
                // print('print 10:26: 3. 失败: ${uploadId}');
                if (uploadId == headImgOssInfo.uploadId) {
                  // avatarUploadInfo.state = 2;
                  // avatarUploadInfo = avatarUploadInfo;
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 2,
                  );
                }
              },
              onProgress: (String uploadId, int done, int total) {
                if (uploadId == headImgOssInfo.uploadId) {
                  // avatarUploadInfo.state = 1;
                  // avatarUploadInfo.progress =
                  //     done.toDouble() / total.toDouble() * 100;
                  // avatarUploadInfo = avatarUploadInfo;
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 1,
                    progress: done.toDouble() / total.toDouble() * 100,
                  );
                }
                // print(
                //     'print 10:24: 2. 上传: ${uploadId}, 上床进度: ${done / total * 100}');
              },
              onSuccess: (String uploadId, String url, String objectKey) {
                // print('print 10:25: 3. 完成: ${uploadId}');

                if (uploadId == headImgOssInfo.uploadId) {
                  // avatarUploadInfo.state = 0;
                  // avatarUploadInfo.url = url;
                  // avatarUploadInfo = avatarUploadInfo;
                  headImg = url;
                  headImgOssInfo = FileInfo(
                    state: 0,
                    url: url,
                    uploadId: uploadId,
                  );
                }
              },
              onCreate: (String uploadId) {
                headImgOssInfo = FileInfo(uploadId: uploadId, state: 0);
                // avatarUploadInfo.uploadId = uploadId;
                // avatarUploadInfo = avatarUploadInfo;
                // print('print 10:23: 1. 创建: ${uploadId}');
                //
                // print('print 10:32: ${avatarUploadInfo}');
              },
            ),
          );

          // AliyunOssUpload().upload(AliyunOssUploadRequest(
          //   bucketName: 'weclubbing',
          //   filePath: value!.path,
          //   uploadId: DateTime.now().millisecondsSinceEpoch.toString(),
          //   objectKey:
          //       "${_otherCardDetailsController.otherCardDetails.cardDetails?.id}_${DateTime.now().millisecondsSinceEpoch}.png",
          //   callbackParam: AliyunOssCallbackParam(callbackUrl: ""),
          // ));

          // AliyunOssUpload().upload(AliyunOssUploadRequest(
          //   uploadId: '123456',

          // try {
          //   AliyunOssUpload().upload(AliyunOssUploadRequest(
          //     bucketName: 'test',
          //     filePath: value.toString(),
          //     uploadId: DateTime.now().millisecondsSinceEpoch.toString(),
          //     objectKey:
          //         "${_otherCardDetailsController.otherCardDetails.cardDetails?.id}_${DateTime.now().millisecondsSinceEpoch}.png",
          //   ));
          // } catch (error, stackTrace) {
          //   Logger().debug(
          //     'createOssStsUploadWithFile',
          //     error: error,
          //     stackTrace: stackTrace,
          //   );
          // }

          // /// 单文件上传
          // await AliyunOssUpload().upload(AliyunOssUploadRequest(
          //   uploadId: '123456',
          //   bucketName: 'weclubbing',
          //   objectKey: 'test.png',
          //   filePath: value?.path ?? '',
          // ));

          /// 分片上传
          // final _uploadId = await AliyunOssUpload()
          //     .initMultipartUpload(const AliyunOssInitMultipartUploadRequest(
          //   bucketName: 'weclubbing',
          //   objectKey: 'test.png',
          // ));
          // await AliyunOssUpload()
          //     .multipartUpload(AliyunOssMultipartUploadRequest(
          //   uploadId: _uploadId,

          //   bucketName: 'weclubbing',
          //   objectKey: 'test.png',
          //   filePath: value?.path ?? '',
          // ));

          // final _data = await _appController.ossStsUploadWithFile(
          //   value!,
          //   "cover_${_userController.userInfo.value.teacherId}_${DateTime.now().millisecondsSinceEpoch}.png",
          // );
          //
          // if (_data != null &&
          //     _data.statusCode == 200 &&
          //     _data.statusMessage == 'OK' &&
          //     _data.fileUrl != null) {
          //   // await Future<void>.delayed(const Duration(seconds: 1));
          //   // _fileUrl(_data.fileUrl);
          // } else {
          //   // await cancel();
          //   // DSOverlay.showText(text: _data?.statusMessage ?? "操作失败,请稍后重试!");
          // }
        },
      );
    }
    // await cancel();
  }

  /// 验证详细
  void verify({
    String type = "",
  }) {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    if (headImg.isEmpty) {
      DSToast.show(text: "请上传头像");
      return;
    }

    if (personalInfo[0].text.isEmpty) {
      DSToast.show(text: "姓名为空");
      return;
    }
    if (personalInfo[1].text.isEmpty) {
      DSToast.show(text: "电话为空");
      return;
    }

    if (!Regular.isChinaPhoneLegal(personalInfo[1].text)) {
      DSToast.show(text: "手机号码不合法");
      return;
    }

    if (companyInfo[0].text.isEmpty) {
      DSToast.show(text: "公司为空");
      return;
    }
    if (companyInfo[1].text.isEmpty) {
      DSToast.show(text: "职位为空");
      return;
    }

    if (type == "edit") {
      updateTemporaryClerks();
    } else if (type == "add") {
      addTemporaryClerks();
    }
  }

  /// 编辑临时名片
  Future<void> updateTemporaryClerks() async {
    if (itemInfo.id == null) {
      DSToast.show(text: "临时名片id为空");
      return;
    }

    if (companyInfo[2].text.isEmpty) {
      DSToast.show(text: "公司地址为空");
      return;
    }

    updateTemporaryClerk(
      operatorUserId: _userController.userId!,
      id: itemInfo.id.toString(),
      headimg: headImg,
      name: personalInfo[0].text,
      phone: personalInfo[1].text,
      wx: personalInfo[2].text,
      company: companyInfo[0].text,
      position: companyInfo[1].text,
      addr: companyInfo[2].text,
      loading: true,
    ).then((value) {
      if (value != null) {
        if (value.result) {
          DSToast.show(text: "临时名片编辑成功");
          _temporaryCardController.temporaryClerkController.refresh();
          Get.back<dynamic>(result: value.data);
        } else {
          DSToast.show(text: "临时名片编辑失败");
        }
      }
    });
  }

  /// 添加临时名片
  Future<void> addTemporaryClerks() async {
    if ((_userController.userInfo.merchantCode ?? "").isEmpty) {
      DSToast.show(text: "用户merchantCode为空");
      return;
    }

    if (pname.value.isEmpty) {
      DSToast.show(text: "公司地址为空");
      return;
    }

    if (addAddr.isEmpty) {
      DSToast.show(text: "详细地址为空");
      return;
    }

    addTemporaryClerk(
      operatorUserId: _userController.userId!,
      operatorClerkMerchantCode: _userController.userInfo.merchantCode!,
      headimg: headImg,
      name: personalInfo[0].text,
      phone: personalInfo[1].text,
      wx: personalInfo[2].text,
      company: companyInfo[0].text,
      position: companyInfo[1].text,
      addr: "${pname.value}${cityname.value}${adname.value}$addAddr",
      loading: true,
    ).then((value) {
      if (value != null) {
        if (value.result) {
          DSToast.show(text: "临时名片新增成功");
          _temporaryCardController.temporaryClerkController.refresh();
          Get.back<dynamic>(result: value.data);
        } else {
          DSToast.show(text: "临时名片新增失败");
        }
      }
    });
  }
}
