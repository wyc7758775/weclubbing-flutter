import 'dart:convert';
import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';

/// 控制器
class EditCardController extends GetxController with CardService {
  /// 初始化
  EditCardController();

  /// 名片详情控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _businessPartController = Get.find<BusinessPartController>();

  /// 阿里云控制器
  late AliyunOssUploaderController _aliyunOssUploaderController;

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

  /// 初始化控制器 51644
  Future<void> init() async {
    /// 姓名
    name = _otherCardDetailsController.otherCardDetails.cardDetails?.name ?? "";

    /// 职位
    position =
        _otherCardDetailsController.otherCardDetails.cardDetails?.position ??
            "";

    /// 电话号码
    phone =
        _otherCardDetailsController.otherCardDetails.cardDetails?.phone ?? "";

    /// 微信
    weChat = _otherCardDetailsController.otherCardDetails.cardDetails?.wx ?? "";

    /// 头像
    avatar =
        _otherCardDetailsController.otherCardDetails.cardDetails?.headimg ?? "";

    /// 图片相册
    final albumUrlListTemp =
        _otherCardDetailsController.otherCardDetails.cardDetails?.albumUrlList;

    if ((albumUrlListTemp ?? []).isNotEmpty) {
      try {
        final List imgList = json.decode(albumUrlListTemp![0]) as List;

        albumUrlList.addAll(imgList.map((dynamic e) => e.toString()).toList());

        /// AliyunOssUploaderItem列表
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

    /// 语音介绍
    voiceUrl =
        _otherCardDetailsController.otherCardDetails.cardDetails?.voiceUrl ??
            "";

    /// 个性签名
    signature =
        _otherCardDetailsController.otherCardDetails.cardDetails?.signature ??
            "";

    /// 视频链接
    videoUrl =
        _otherCardDetailsController.otherCardDetails.cardDetails?.videoUrl ??
            "";

    // if (videoUrl.isNotEmpty) {
    //   controller[0].assignAll([
    //     AliyunOssUploaderItem(
    //       url: videoUrl,
    //       status: DSUploaderStatus.successed,
    //       isImage: false,
    //       isVideo: true,
    //     )
    //   ]);
    // }

    /// 视频介绍
    videoDesc =
        _otherCardDetailsController.otherCardDetails.cardDetails?.videoDesc ??
            "";
    // initOssVoice();
  }

  // /// 初始化音频链接
  // Future<void> initOssVoice() async {
  //   _aliyunOssUploaderController = AliyunOssUploaderController(
  //     onAliyunUploadSuccess: (success) {
  //       if (success.url != null) {
  //         _voiceUrl(success.url);
  //       }
  //     },
  //     onAliyunUploading: (value) {
  //       // print('print 16:21: ${value.progress}');
  //     },
  //   );
  //   AliyunOssUpload().addUploadListener(_aliyunOssUploaderController);
  // }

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

  /// 语音介绍
  final _voiceUrl = "".obs;

  /// 获取语音介绍
  String get voiceUrl => _voiceUrl.value;

  /// 设置语音介绍
  set voiceUrl(String value) {
    _voiceUrl(value);
  }

  /// 个性签名
  final _signature = "".obs;

  /// 外界获取个性签名
  String get signature => _signature.value;

  /// 外界设置个性签名
  set signature(String value) {
    _signature(value);
  }

  /// 视频介绍
  final _videoDesc = "".obs;

  /// 外界获取视频介绍
  String get videoDesc => _videoDesc.value;

  /// 外界设置视频介绍
  set videoDesc(String value) {
    _videoDesc(value);
  }

  /// ---------
  /// 公用-开始
  /// ---------

  /// 录音文件详细信息
  final _voiceResources = RecordResponse().obs;

  /// 获取录音文件详情信息
  RecordResponse get voiceResources => _voiceResources.value;

  /// 设置录音文件详情信息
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
  final _albumUrlList = <String>[].obs;

  /// 外部获取该数值
  List<String> get albumUrlList => _albumUrlList;

  /// 外部设置数值
  set albumUrlList(List<String> value) {
    _albumUrlList(value);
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
  final _videoUrl = "".obs;

  /// 获取视频介绍
  String get videoUrl => _videoUrl.value;

  /// 设置视频介绍
  set videoUrl(String value) {
    _videoUrl(value);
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

  /// 处理音频上传
  Future<void> handleOssVoiceUpload() async {
    if (voiceResources.path != null) {
      // _aliyunOssUploaderController.addAll([
      //   AliyunOssUploaderItem(
      //     objectKey: "merchant/audio",
      //     path: voiceResources.path,
      //   )
      // ]);
      // AliyunController().upload(
      //   voiceResources.path!,
      //   AliyunListener(
      //     onError: (String uploadId, String error) {},
      //     onProgress: (String uploadId, int done, int total) {},
      //     onSuccess: (String uploadId, String url, String objectKey) {
      //       _voiceUrl(url);
      //     },
      //     onCreate: (String uploadId) {},
      //   ),
      // );
    }
  }

  /// 提交数据(包括保存和预览)
  /// 保存: save
  /// 预览: preview
  Future<void> handleData({String type = "save"}) async {
    // await handleOssVoiceUpload();

    final modelData = CardInfoResponseData();

    modelData.merchantCode = _otherCardDetailsController
            .otherCardDetails.cardDetails?.merchantCode ??
        "";

    /// id
    modelData.id =
        _otherCardDetailsController.otherCardDetails.cardDetails?.id ?? "";

    /// 头像
    modelData.headimg = avatar;

    /// 姓名
    modelData.name = name;

    /// 职位
    modelData.position = position;

    ///
    modelData.merchantName = _otherCardDetailsController
            .otherCardDetails.cardDetails?.merchantName ??
        "";

    /// 手机号码
    modelData.phone = phone;

    /// 微信
    modelData.wx = weChat;

    /// 语音介绍
    modelData.voiceUrl = voiceUrl;

    /// 个性签名
    modelData.signature = signature;

    /// 视频介绍oss链接
    modelData.videoUrl = videoUrl;

    /// 视频介绍
    modelData.videoDesc = videoDesc;

    modelData.albumUrlList = [json.encode(albumUrlList)];

    /// 相册url
    modelData.albumUrl = json.encode(albumUrlList);

    /// 提交贺卡祝福
    // BIZ_USER_MERCHANT_SHARE_MINE_ADD:REMOTE_URL + "/biz/usermerchantshare/mine/add",

    /// 获取贺卡祝福
    // BIZ_USERSHARE_GET: REMOTE_URL + '/biz/usershare/get',

    /// 设置类型
    if (info["type"] != null) {
      modelData.styleType = info["type"].toString();
    }

    if (info["type"] == "festival") {
      if (info["params"] != null) {
        /// 挂件url
        modelData.pendantUrl = (info["params"]["pendant"] ?? "").toString();

        /// 主题背景音乐
        modelData.bgmUrl = (info["params"]["bgmUrl"] ?? "").toString();

        /// 主题框
        modelData.boxUrl = (info["params"]["boxUrl"] ?? "").toString();

        /// 主题贺卡中间图片
        modelData.imgUrl = (info["params"]["imgUrl"] ?? "").toString();

        /// 名片背景url
        modelData.bgskinUrl = (info["params"]["bgskin"] ?? "").toString();

        ///
        modelData.clerkskinUrl = (info["params"]["clerkskin"] ?? "").toString();
      }
    }

    print('print 19:59: ${modelData}');

    // if (info["type"] == "business") {
    //   if (type == "save") {
    //     submit(item: modelData);
    //   } else if (type == "preview") {
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.business,
    //       arguments: {"type": "edit", "params": modelData},
    //     );
    //   }
    // } else if (info["type"] == "festival") {
    //   if (type == "save") {
    //     submit(item: modelData);
    //   } else if (type == "preview") {
    //     final data = {"type": "edit", "params": modelData};
    //     _otherCardDetailsController.info(data);
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.festival,
    //       arguments: {"type": "edit", "params": modelData},
    //     );
    //   }
    // }

    /// type: business(商务),festival(贺卡)
    if (info["type"] == "business" || info["type"] == "festival") {
      if (type == "save") {
        await submit(item: modelData);
      } else if (type == "preview") {
        /// 旧版代码
        // if (info["type"] == "business") {
        //   Get.toNamed<dynamic>(
        //     CardPageKeys.business,
        //     arguments: {"type": CardJumpType.edit, "params": modelData},
        //   );
        // } else if (info["type"] == "festival") {
        //   Get.toNamed<dynamic>(
        //     CardPageKeys.festival,
        //     arguments: {"type": CardJumpType.edit, "params": modelData},
        //   );
        // }

        /// 新版代码
        Get.toNamed<dynamic>(
          CardPageKeys.cardDetails,
          arguments: {"type": CardJumpType.edit, "params": modelData},
        );
      }
    } else {
      await submit(item: modelData);
    }
  }

  /// 提交数据
  Future<void> submit({required CardInfoResponseData item}) async {
    if (item.merchantCode == null || item.name == null) {
      return;
    }

    await editMyCardInfo(
      merchantCode: item.merchantCode!,
      name: item.name!,
      phone: item.phone,
      email: item.email,
      addr: item.addr,
      sex: item.sex,
      headimg: item.headimg,
      position: item.position,
      qq: item.qq,
      wx: item.wx,
      userId: item.userId,
      videoUrl: item.videoUrl,
      voiceUrl: item.voiceUrl,
      albumUrl: item.albumUrl,
      signature: item.signature,
      styleId: item.styleId,
      styleType: item.styleType,
      pendantUrl: item.pendantUrl,
      bgskinUrl: item.bgskinUrl,
      clerkskinUrl: item.clerkskinUrl,
      boxUrl: item.boxUrl,
      imgUrl: item.imgUrl,
      bgmUrl: item.bgmUrl,
      videoDesc: item.videoDesc,
    );
  }

  @override
  void dispose() {
    AliyunOssUpload().removeUploadListener(_aliyunOssUploaderController);
    _aliyunOssUploaderController.dispose();
    super.dispose();
  }
}
