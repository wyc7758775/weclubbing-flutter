import 'dart:convert';
import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class EditCardController extends GetxController {
  /// 初始化
  EditCardController();

  /// 名片详情控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _businessPartController = Get.find<BusinessPartController>();

  ///
  final info = (Get.arguments as Map).obs;

  /// oss上传控制器
  final List<AliyunOssUploaderController> controller =
      List.generate(2, (index) {
    if (index == 0) {
      /// 视频介绍
      return AliyunOssUploaderController(
        pickAssetsProps: const AliyunOssUploaderPickAssetsProps(
          requestType: RequestType.video,
        ),
        pickFromCameraProps: const AliyunOssUploaderPickFromCameraProps(
          enableRecording: true,
          onlyEnableRecording: true,
        ),
      );
    } else {
      /// 图片介绍
      return AliyunOssUploaderController(
        pickAssetsProps: const AliyunOssUploaderPickAssetsProps(
          requestType: RequestType.image,
        ),
      );
    }
  });

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    name = _otherCardDetailsController.otherCardDetails.cardDetails?.name ?? "";
    position =
        _otherCardDetailsController.otherCardDetails.cardDetails?.position ??
            "";
    phone =
        _otherCardDetailsController.otherCardDetails.cardDetails?.phone ?? "";
    weChat = _otherCardDetailsController.otherCardDetails.cardDetails?.wx ?? "";
    avatar =
        _otherCardDetailsController.otherCardDetails.cardDetails?.headimg ?? "";

    final albumUrlList =
        _otherCardDetailsController.otherCardDetails.cardDetails?.albumUrlList;

    if ((albumUrlList ?? []).isNotEmpty) {
      try {
        final List imgList = json.decode(albumUrlList![0]) as List;

        final List<AliyunOssUploaderItem> temp = [];

        if (imgList.isNotEmpty) {
          imgList.asMap().keys.map((index) {
            temp.add(AliyunOssUploaderItem(
              url: imgList[index].toString(),
              status: DSUploaderStatus.successed,
            ));
          }).toList();
          controller[1].assignAll(temp);
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'albumUrlList转化失败!',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 后台返回的头像oss链接
  final _avatar = "".obs;

  ///  外界获取头像oss链接
  String get avatar => _avatar.value;

  /// 外界设置头像oss链接
  set avatar(String value) {
    _avatar(value);
  }

  /// 名字
  final _name = "".obs;

  /// 外界获取名字
  String get name => _name.value;

  /// 外界设置名字
  set name(String value) {
    _name(value);
  }

  /// 职位
  final _position = "".obs;

  /// 外界获取职位
  String get position => _position.value;

  /// 外界设置职位
  set position(String value) {
    _position(value);
  }

  /// 手机号码
  final _phone = "".obs;

  /// 外界获取手机号码
  String get phone => _phone.value;

  /// 外界设置手机号码
  set phone(String value) {
    _phone(value);
  }

  /// 微信
  final _weChat = "".obs;

  /// 外界获取微信
  String get weChat => _weChat.value;

  /// 外界设置微信
  set weChat(String value) {
    _weChat(value);
  }

  /// ----------
  /// 商务名片内容
  /// ----------

  /// 个性签名
  final _signature = "".obs;

  /// 外界获取个性签名
  String get signature => _signature.value;

  /// 外界设置个性签名
  set signature(String value) {
    _signature(value);
  }

  /// 视频介绍
  final _videoIntroduction = "".obs;

  /// 外界获取视频介绍
  String get videoIntroduction => _videoIntroduction.value;

  /// 外界设置视频介绍
  set videoIntroduction(String value) {
    _videoIntroduction(value);
  }

  /// ---------
  /// 公用-开始
  /// ---------

  /// 录音文件详细信息
  final _voiceResources = RecordResponse().obs;

  ///
  RecordResponse get voiceResources => _voiceResources.value;

  ///
  set voiceResources(RecordResponse value) {
    _voiceResources(value);
  }

  /// 图片相册-本地资源保存
  final _pictureAlbumList = <AssetEntity>[].obs;

  /// 外部获取该数值
  List<AssetEntity> get pictureAlbumList => _pictureAlbumList;

  /// 外部设置数值
  set pictureAlbumList(List<AssetEntity> value) {
    _pictureAlbumList(value);
  }

  /// 图片相册-oss返回的资源
  final _pictureAlbumOssList = <String>[].obs;

  /// 外部获取该数值
  List<String> get pictureAlbumOssList => _pictureAlbumOssList;

  /// 外部设置数值
  set pictureAlbumOssList(List<String> value) {
    _pictureAlbumOssList(value);
  }

  /// 视频介绍-本地资源
  final _videoResourceList = <AssetEntity>[].obs;

  ///
  List<AssetEntity> get videoResourceList => _videoResourceList;

  ///
  set videoResourceList(List<AssetEntity> value) {
    _videoResourceList(value);
  }

  /// 视频介绍-oss资源链接
  final _videoResourceOssList = <String>[].obs;

  ///
  List<String> get videoResourceOssList => _videoResourceOssList;

  ///
  set videoResourceOssList(List<String> value) {
    _videoResourceOssList(value);
  }

  /// 上传图片到oss
  Future<void> createOssStsUploadWithFile(
    List<AssetEntity>? assets, {
    String? type,
  }) async {
    if (type == "image") {
      _pictureAlbumList.assignAll(assets!.toList());
    } else if (type == "video") {
      _videoResourceList.assignAll(assets!.toList());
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
          AliyunOssUpload().upload(AliyunOssUploadRequest(
            bucketName: 'weclubbing',
            filePath: value!.path,
            uploadId: DateTime.now().millisecondsSinceEpoch.toString(),
            objectKey:
                "${_otherCardDetailsController.otherCardDetails.cardDetails?.id}_${DateTime.now().millisecondsSinceEpoch}.png",
            callbackParam: AliyunOssCallbackParam(callbackUrl: ""),
          ));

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
}
