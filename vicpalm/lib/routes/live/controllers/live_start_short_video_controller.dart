import 'dart:convert';
import 'dart:math';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/commons/short_video_utils.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_start_short_video_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 短视频控制器
class LiveStartShortVideoController extends GetxController
    with LiveStartShortVideoService {
  /// 构造
  LiveStartShortVideoController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    _init();
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    _close();
  }

  /// 初始化控制器
  Future<void> _init() async {
    getShortVideoDraftInfo();
  }

  /// 销毁控制器
  Future<void> _close() async {
    uploadController.dispose();
  }

  /// 草稿//////////////////////////////////////////////////////////////////////

  /// 草稿数量
  int get draftCount => _draftCount.value;
  final _draftCount = 0.obs;

  /// 草稿视频
  String get draftVideo => _draftVideo.value;
  final _draftVideo = ''.obs;
  set draftVideo(String val) {
    _draftVideo(val);
  }

  /// 草稿视频图片
  String get draftVideoImage => _draftVideoImage.value;
  final _draftVideoImage = ''.obs;
  set draftVideoImage(String val) {
    _draftVideoImage(val);
  }

  /// 清除草稿数据
  void clearDraft() {
    _draftCount(0);
    _draftVideo('');
    _draftVideoImage('');
  }

  /// 获取短视频草稿信息
  Future<void> getShortVideoDraftInfo({
    bool forceRefresh = false,
  }) async {
    if (_userController.merchantCodeValid) {
      final _result = await getShortVideoDraftInfoService(
        merchantCode: _userController.merchantCode!,
        forceRefresh: forceRefresh,
      );
      if (_result != null) {
        final _count = _result.count ?? 0;
        if (_count != draftCount) {
          _draftCount(_count);
        }
        if (_count == 0) {
          clearDraft();
          return;
        }
        if (_result.jsonUrl != null && _result.jsonUrl!.isNotEmpty) {
          final _videoUrl = _result.jsonUrl!.videoUrl;
          if (_videoUrl != null &&
              _videoUrl.isNotEmpty &&
              _videoUrl != draftVideo) {
            _draftVideo(_videoUrl);
          }
          final _videoImageUrl = _result.jsonUrl!.imageUrl;
          if (_videoImageUrl != null &&
              _videoImageUrl.isNotEmpty &&
              _videoImageUrl != draftVideo) {
            _draftVideoImage(_videoImageUrl);
          }
        }
      }
    }
  }

  /// 商品//////////////////////////////////////////////////////////////////////

  /// 选中的商品
  set selectedGoods(LiveGetShortVideoGoodsListItem val) {
    _selectedGoods(val);
    _selectedGoods.refresh();
  }

  /// 选中的商品
  LiveGetShortVideoGoodsListItem get selectedGoods => _selectedGoods.value;
  final _selectedGoods = LiveGetShortVideoGoodsListItem().obs;

  /// 设置选中的商品
  void toggleSelectedGoods(LiveGetShortVideoGoodsListItem value) {
    if (value.id != selectedGoods.id) {
      _selectedGoods(value);
    } else {
      _selectedGoods(LiveGetShortVideoGoodsListItem());
    }
  }

  /// 确定选中的商品
  void confirmSelectedGoods() {
    if (selectedGoods.id != null) {
      Get.back<void>();
    } else {
      DSToast.show(text: '请选择商品');
    }
  }

  /// 短视频//////////////////////////////////////////////////////////////////////

  /// 阿里云oss上传控制器
  AliyunOssUploadController uploadController = AliyunOssUploadController();

  /// 短视频上传项
  AliyunOssUploadItem get shortVideoUploadItem => _shortVideoUploadItem.value;
  final _shortVideoUploadItem = AliyunOssUploadItem().obs;

  /// 设置短视频文件并上传
  Future<void> setShortVideoUploadItemByAsset(AssetEntity value) async {
    final _value = await value.originFile;
    if (_value == null || _value.path.isEmpty) {
      DSToast.show(text: '上传失败');
      return;
    }
    DSOverlayFutureFunc? _cancelToast;
    _cancelToast = DSToast.show(
      type: DSToastType.loading,
      textWidget: StreamBuilder<AliyunOssUploadItem>(
        stream: uploadController.uploadProgressStream,
        builder: (context, snapshot) {
          final _item = snapshot.data;
          final _progress = min<double>(
              1,
              _item != null && _item.uploadId == shortVideoUploadItem.uploadId
                  ? _item.progress
                  : 0);
          if (_item != null &&
              (_item.status == AliyunOssUploadStatus.successed ||
                  _item.status == AliyunOssUploadStatus.failed)) {
            _shortVideoUploadItem(_item);
            _cancelToast?.call();
            _cancelToast = null;
          }
          return Text(
            '上传${(_progress * 100).toInt().toString()}%',
            style: context.t12.color_white(context),
          );
        },
      ),
      onCloseEnd: () async {
        // 重置上传控制器
        uploadController.dispose();
        uploadController = AliyunOssUploadController();
        if (shortVideoUploadItem.status == AliyunOssUploadStatus.successed) {
          await Get.toNamed<void>(
            LiveShortVideoPageKeys.liveShortVideoSelectGoodsListPage,
          );
          //拼接参数
          var item = LiveGetShortVideoListItem();
          item.merchantCode = _userController.merchantCode;
          final temp = LiveGetShortVideoListItemOrderEvent();
          temp.name = selectedGoods.title;
          temp.image = selectedGoods.fileJson;
          temp.minPrice = selectedGoods.minPrice;
          temp.eventType = selectedGoods.typeCode;
          temp.code = selectedGoods.code;
          temp.typeCode = selectedGoods.product?.typeCode;
          temp.eventTypeName = selectedGoods.typeCode;
          item.orderEvent = temp;
          item.url = shortVideoUploadItem.url;
          draftVideo = shortVideoUploadItem.url ?? "";
          draftVideoImage =
              "$draftVideo?x-oss-process=video/snapshot,t_1000,f_jpg,ar_auto";
          await Get.toNamed<void>(LiveShortVideoPageKeys.liveShortVideoEditPage,
              arguments: item);
        } else if (shortVideoUploadItem.status ==
            AliyunOssUploadStatus.failed) {
          DSToast.show(text: '上传失败');
        }
      },
    );
    _shortVideoUploadItem(
      AliyunOssUploadItem(
        bucketName: Get.find<AppController>().ossSts.bucket ?? '',
        objectKey: 'merchant/shortVideo',
        personKey: _userController.userId,
        path: _value.path,
      ),
    );
    // 清除并添加一个
    uploadController.assign(shortVideoUploadItem);
  }

  /// 设置短视频文件路径
  Future<void> setShortVideoUploadItemByPath(
      String path, LiveGetShortVideoListItem item) async {
    if (path.isEmpty) {
      return;
    }
    _shortVideoUploadItem(
      AliyunOssUploadItem(
        bucketName: Get.find<AppController>().ossSts.bucket ?? '',
        objectKey: 'merchant/shortVideo',
        personKey: _userController.userId,
        path: path,
        status: AliyunOssUploadStatus.successed,
        progress: 1.0,
      ),
    );
    Get.toNamed<void>(
      LiveShortVideoPageKeys.liveShortVideoEditPage,
      arguments: item,
    );
  }

  ///  删除短视频
  Future<void> shortVoidDelete({required String id}) async {
    final result = await deleteVoid(id: id);
    DSToast.show(text: result?.message);
  }

  ///  草稿箱编辑、发布视频
  Future<void> shortVoidEdit(
      {required String id,
      required String merchantCode,
      required String eventCodes,
      String? description,
      int? isDraft}) async {
    // 数据封装
    var list = <dynamic>[];
    list.add(<String, dynamic>{
      "type": "video",
      "value": draftVideo,
      "image": draftVideoImage
    });
    if (description != null && description != "") {
      list.add({
        "type": "text",
        "value": description,
      });
    }
    final result = await editVoid(
        id: id,
        merchantCode: merchantCode,
        url: draftVideo,
        jsonUrl: json.encode(list),
        eventCodes: eventCodes,
        description: description,
        isDraft: isDraft);
    DSToast.show(text: result?.message ?? "");
    Get.back<dynamic>();
  }

  ///  发布视频
  Future<void> shortVoidPublish({
    required String merchantCode,
    required String eventCodes,
    int? isDraft,
    String? description,
  }) async {
    // 数据封装
    var list = <dynamic>[];
    list.add(<String, dynamic>{
      "type": "video",
      "value": draftVideo,
      "image": draftVideoImage
    });
    if (description != null && description != "") {
      list.add({
        "type": "text",
        "value": description,
      });
    }
    final result = await publishVoid(
        merchantCode: merchantCode,
        url: draftVideo,
        jsonUrl: json.encode(list),
        eventCodes: eventCodes,
        description: description,
        isDraft: isDraft);
    DSToast.show(text: result?.message ?? "");
    Get.back<dynamic>();
  }
}
