import 'dart:convert';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/img_basic_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/video_basic_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class EditCardController extends GetxController with CardService {
  /// 初始化
  EditCardController();

  /// 名片详情控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  // ///
  // final info =
  //     (Get.arguments != null ? Get.arguments as Map : <dynamic, dynamic>{}).obs;

  /// 图片上传
  final ImgBasicPage imageBasePage = const ImgBasicPage();

  /// 视频上传
  final VideoBasicPage videoBasicPage = const VideoBasicPage();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器 51644
  Future<void> init() async {
    final cardDetails = _otherCardDetailsController.cardDetails;

    /// 头像
    avatar = cardDetails.headimg ?? "";

    /// 姓名
    basisInfo[0].text = cardDetails.name ?? "";

    /// 职位
    basisInfo[1].text = cardDetails.position ?? "";

    /// 手机号码
    basisInfo[2].text = cardDetails.phone ?? "";

    /// 微信
    basisInfo[3].text = cardDetails.wx ?? "";

    /// 图片相册
    final albumUrlListTemp = cardDetails.albumUrlList;

    if ((albumUrlListTemp ?? []).isNotEmpty) {
      try {
        final List imgList = json.decode(albumUrlListTemp![0]) as List;

        albumUrlList.addAll(imgList.map((dynamic e) => e.toString()).toList());
      } catch (error, stackTrace) {
        Logger().debug(
          'albumUrlList转化失败!',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }

    /// 语音介绍
    voiceUrl = cardDetails.voiceUrl ?? "";

    /// 语音时长
    voiceLength = cardDetails.voiceLength ?? "";

    /// 个性签名
    signatureInput.text = cardDetails.signature ?? "";

    /// 祝福语
    blessingInput.text = cardDetails.blessing ?? "";

    /// 视频链接
    videoUrl = cardDetails.videoUrl ?? "";

    /// 视频介绍
    videoDescInput.text = cardDetails.videoDesc ?? "";
  }

  /// 后台返回的头像oss链接
  final _avatar = "".obs;

  ///  外界获取头像oss链接
  String get avatar => _avatar.value;

  /// 外界设置头像oss链接
  set avatar(String value) {
    _avatar(value);
  }

  /// 头像-临时上传列表
  final _avatarUploadInfo = FileInfo(state: 0).obs;

  /// 获取头像-临时上传列表
  FileInfo get avatarUploadInfo => _avatarUploadInfo.value;

  /// 设置头像-临时上传列表
  set avatarUploadInfo(FileInfo value) {
    _avatarUploadInfo(value);
    _avatarUploadInfo.refresh();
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

  /// 语音介绍时长
  final _voiceLength = "".obs;

  /// 获取语音介绍时长
  String get voiceLength => _voiceLength.value;

  /// 设置语音介绍时长
  set voiceLength(String value) {
    _voiceLength(value);
  }

  /// 个性签名
  final signatureInput = TextEditingController();

  /// 祝福语
  final blessingInput = TextEditingController();

  /// 视频介绍
  final videoDescInput = TextEditingController();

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

  /// 图片相册-临时文件上传列表
  final _albumUrlUploadList = <FileInfo>[].obs;

  ///
  List<FileInfo> get albumUrlUploadList => _albumUrlUploadList;

  ///
  set albumUrlUploadList(List<FileInfo> value) {
    _albumUrlUploadList(value);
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

  /// 视频介绍-临时上传文件列表
  final _videoUploadList = <FileInfo>[].obs;

  ///
  List<FileInfo> get videoUploadList => _videoUploadList;

  ///
  set videoUploadList(List<FileInfo> value) {
    _videoUploadList(value);
  }

  /// 基础信息
  final basisInfo = List.generate(4, (index) => TextEditingController());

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
          AliyunController().upload(
            value!.path,
            AliyunListener(
              onError: (String uploadId, String error) {
                // print('print 10:26: 3. 失败: ${uploadId}');
                if (uploadId == avatarUploadInfo.uploadId) {
                  // avatarUploadInfo.state = 2;
                  // avatarUploadInfo = avatarUploadInfo;
                  avatarUploadInfo = FileInfo(
                    uploadId: uploadId,
                    state: 2,
                  );
                }
              },
              onProgress: (String uploadId, int done, int total) {
                if (uploadId == avatarUploadInfo.uploadId) {
                  // avatarUploadInfo.state = 1;
                  // avatarUploadInfo.progress =
                  //     done.toDouble() / total.toDouble() * 100;
                  // avatarUploadInfo = avatarUploadInfo;
                  avatarUploadInfo = FileInfo(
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

                if (uploadId == avatarUploadInfo.uploadId) {
                  // avatarUploadInfo.state = 0;
                  // avatarUploadInfo.url = url;
                  // avatarUploadInfo = avatarUploadInfo;
                  avatar = url;
                  avatarUploadInfo = FileInfo(
                    state: 0,
                    url: url,
                    uploadId: uploadId,
                  );
                }
              },
              onCreate: (String uploadId) {
                avatarUploadInfo = FileInfo(uploadId: uploadId, state: 0);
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

  /// 提交数据(包括保存和预览)
  /// 保存: save
  /// 预览: preview
  Future<bool> handleData({
    String type = "save",
    String cardType = "",
  }) async {
    // await handleOssVoiceUpload();

    Map info = _chooseCardTemplateController
        .cardTypeLists[_chooseCardTemplateController.currentIndex[0]];

    if (info["type"] == "business" || info["type"] == "festival") {
      if (_chooseCardTemplateController.currentIndex[1] == -1) {
        DSToast.show(text: "请选择皮肤样式");
        return false;
      }
    }

    final modelData = CardInfoResponseData();

    modelData.merchantCode =
        _otherCardDetailsController.cardDetails.merchantCode ?? "";

    /// id
    modelData.id = _otherCardDetailsController.cardDetails.id ?? "";

    /// 头像
    modelData.headimg = avatar;

    /// 姓名
    modelData.name = basisInfo[0].text;

    /// 职位
    modelData.position = basisInfo[1].text;

    /// 手机号码
    modelData.phone = basisInfo[2].text;

    /// 微信
    modelData.wx = basisInfo[3].text;

    ///
    modelData.merchantName =
        _otherCardDetailsController.cardDetails.merchantName ?? "";

    /// 语音介绍
    modelData.voiceUrl = voiceUrl;

    /// 语音时长
    modelData.voiceLength = voiceLength;

    /// 个性签名
    modelData.signature = signatureInput.text;

    /// 祝福语
    modelData.blessing = blessingInput.text;

    /// 视频介绍oss链接
    modelData.videoUrl = videoUrl;

    /// 视频介绍
    modelData.videoDesc = videoDescInput.text;

    modelData.albumUrlList = [json.encode(albumUrlList)];

    /// 相册url
    modelData.albumUrl = json.encode(albumUrlList);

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

    /// 说明新头像还在上传,禁止提交
    if (avatarUploadInfo.state == 1) {
      DSToast.show(text: "头像正在上传中, 请稍后再提交");
      return false;
    }

    /// 判断头像是否为空
    if (avatar.isEmpty) {
      DSToast.show(text: "请输入上传头像!");
      return false;
    }

    /// 判断名字是否为空
    if (basisInfo[0].text.isEmpty) {
      DSToast.show(text: "请输入名字!");
      return false;
    }

    /// 判断电话是否为空
    if (basisInfo[2].text.isEmpty) {
      DSToast.show(text: "请输入手机号码!");
      return false;
    } else {
      if (!Regular.isChinaPhoneLegal(basisInfo[2].text)) {
        DSToast.show(text: "手机号码不合法");
        return false;
      }
    }

    if (info["type"] == "business") {
      /// 判断图片相册是否已经上传完成
      if (albumUrlUploadList.isNotEmpty || albumUrlList.isNotEmpty) {
        List<String> temp = [];
        for (var item in albumUrlUploadList) {
          if (item.state == 2) {
            DSToast.show(text: "文件上传失败,请检查重试!");
            return false;
          }
          if (item.state != 0) {
            DSToast.show(text: "文件上传中!");
            return false;
          }
          if (item.url != null) {
            temp.add(item.url!);
          }
        }

        if (temp.isNotEmpty) {
          albumUrlList = temp;
        }

        /// 相册url
        modelData.albumUrl = json.encode(albumUrlList);
      }

      /// 判断视频是否已经上传成功
      if (videoUploadList.isNotEmpty || videoUrl.isNotEmpty) {
        List<String> temp = [];
        for (var item in videoUploadList) {
          if (item.state == 2) {
            DSToast.show(text: "文件上传失败,请检查重试!");
            return false;
          }
          if (item.state != 0) {
            DSToast.show(text: "文件上传中!");
            return false;
          }
          if (item.url != null) {
            temp.add(item.url!);
          }
        }
        if (temp.isNotEmpty) {
          videoUrl = temp[0];
        }

        /// 视频介绍oss链接
        modelData.videoUrl = videoUrl;
      }

      if (type == "save") {
        return await submit(item: modelData);
      } else if (type == "preview") {
        Get.toNamed<dynamic>(
          CardPageKeys.cardDetails,
          arguments: {"type": CardJumpType.edit, "params": modelData},
        );
      }
    } else if (info["type"] == "festival") {
      if (blessingInput.text.isEmpty) {
        DSToast.show(text: "请输入贺卡祝福");
        return false;
      }
      if (type == "save") {
        return await submit(item: modelData);
      } else if (type == "preview") {
        Get.toNamed<dynamic>(
          CardPageKeys.cardDetails,
          arguments: {"type": CardJumpType.edit, "params": modelData},
        );
      }
    } else if (info["type"] == "placard") {
      /// 判断图片相册是否已经上传完成
      if (albumUrlUploadList.isNotEmpty || albumUrlList.isNotEmpty) {
        List<String> temp = [];
        for (var item in albumUrlUploadList) {
          if (item.state == 2) {
            DSToast.show(text: "文件上传失败,请检查重试!");
            return false;
          }
          if (item.state != 0) {
            DSToast.show(text: "文件上传中!");
            return false;
          }
          if (item.url != null) {
            temp.add(item.url!);
          }
        }

        if (temp.isNotEmpty) {
          albumUrlList = temp;
        }

        /// 相册url
        modelData.albumUrl = json.encode(albumUrlList);
      } else {
        DSToast.show(text: "请上传图片!");
        return false;
      }

      if (blessingInput.text.isEmpty) {
        DSToast.show(text: "请输入私人定制");
        return false;
      }

      return await submit(item: modelData);
    } else if (info["type"] == "video") {
      /// 判断视频是否已经上传成功或者已有视频链接跳进判断条件
      if (videoUploadList.isNotEmpty || videoUrl.isNotEmpty) {
        List<String> temp = [];
        for (var item in videoUploadList) {
          if (item.state == 2) {
            DSToast.show(text: "文件上传失败,请检查重试!");
            return false;
          }
          if (item.state != 0) {
            DSToast.show(text: "文件上传中!");
            return false;
          }
          if (item.url != null) {
            temp.add(item.url!);
          }
        }
        if (temp.isNotEmpty) {
          videoUrl = temp[0];
        }

        /// 视频介绍oss链接
        modelData.videoUrl = videoUrl;
      } else {
        DSToast.show(text: "请上传视频!");
        return false;
      }

      if (blessingInput.text.isEmpty) {
        DSToast.show(text: "请输入私人定制!");
        return false;
      }

      return await submit(item: modelData);
    }

    // /// type: business(商务),festival(贺卡)
    // if (info["type"] == "business" || info["type"] == "festival") {
    //   if (type == "save") {
    //     if (info["type"] == "business") {
    //       if (voiceResources.path != null && voiceUrl.isEmpty) {
    //         DSToast.show(text: "语音尚未上传成功!");
    //         return false;
    //       }
    //     }
    //
    //     // await submit(item: modelData);
    //   } else if (type == "preview") {
    //     /// 旧版代码
    //     // if (info["type"] == "business") {
    //     //   Get.toNamed<dynamic>(
    //     //     CardPageKeys.business,
    //     //     arguments: {"type": CardJumpType.edit, "params": modelData},
    //     //   );
    //     // } else if (info["type"] == "festival") {
    //     //   Get.toNamed<dynamic>(
    //     //     CardPageKeys.festival,
    //     //     arguments: {"type": CardJumpType.edit, "params": modelData},
    //     //   );
    //     // }
    //
    //     /// 新版代码
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.cardDetails,
    //       arguments: {"type": CardJumpType.edit, "params": modelData},
    //     );
    //   }
    // } else {
    //   // await submit(item: modelData);
    // }
    return false;
  }

  /// 提交数据
  Future<bool> submit({required CardInfoResponseData item}) async {
    if (item.merchantCode == null || item.name == null) {
      return false;
    }

    final _result = await editMyCardInfo(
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
      voiceLength: item.voiceLength,
      albumUrl: item.albumUrl,
      signature: item.signature,
      blessing: item.blessing,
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

    if (_result != null) {
      return true;
    }

    return false;
  }

  @override
  void dispose() {
    super.dispose();
  }
}
