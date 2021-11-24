import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/apply_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class ApplyCardController extends GetxController
    with ApplyService, CardService {
  /// 初始化
  ApplyCardController();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 基础信息
  final basisInfo = List.generate(3, (index) => TextEditingController());

  /// 申请名片
  final _applyRequest = ApplyRequest(merchantCode: '', company: '').obs;

  ///
  ApplyRequest get applyRequest => _applyRequest.value;

  ///
  set applyRequest(ApplyRequest value) {
    _applyRequest(value);
  }

  /// 公司
  final _company = "".obs;

  /// 获取公司
  String get company => _company.value;

  /// 设置公司
  set company(String value) {
    _company(value);
  }

  /// 电话
  final _phone = "".obs;

  /// 获取电话
  String get phone => _phone.value;

  /// 设置电话
  set phone(String value) {
    _phone(value);
  }

  /// 地址
  final _addr = "".obs;

  /// 获取地址
  String get addr => _addr.value;

  /// 设置地址
  set addr(String value) {
    _addr(value);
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

  /// 姓名
  final _name = "".obs;

  /// 获取姓名
  String get name => _name.value;

  /// 设置姓名
  set name(String value) {
    _name(value);
  }

  /// 职位
  final _position = "事业合伙人".obs;

  /// 获取职位
  String get position => _position.value;

  /// 获取职位
  set position(String value) {
    _position(value);
  }

  /// 微信
  final _wx = "".obs;

  /// 获取微信
  String get wx => _wx.value;

  /// 设置微信
  set wx(String value) {
    _wx(value);
  }

  /// 背景图片
  final _bgList = <String>[].obs;

  /// 获取背景图片
  List<String> get bgList => _bgList;

  /// 设置背景图片
  set bgList(List<String> value) {
    _bgList(value);
  }

  /// 上传图片到oss
  Future<void> createOssStsUploadWithFile(
    List<AssetEntity>? assets, {
    String? type,
  }) async {
    for (final AssetEntity entity in assets!) {
      await entity.originFile.then(
        (value) async {
          AliyunController().upload(
            value!.path,
            AliyunListener(
              onError: (String uploadId, String error) {
                if (uploadId == headImgOssInfo.uploadId) {
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 2,
                  );
                }
              },
              onProgress: (String uploadId, int done, int total) {
                if (uploadId == headImgOssInfo.uploadId) {
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 1,
                    progress: done.toDouble() / total.toDouble() * 100,
                  );
                }
              },
              onSuccess: (String uploadId, String url, String objectKey) {
                if (uploadId == headImgOssInfo.uploadId) {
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
              },
            ),
          );
        },
      );
    }
  }

  /// 申请企业名片
  Future<void> handleApplyMerchantClerk() async {
    if (applyRequest.merchantCode.isEmpty) {
      DSToast.show(text: "商家code为空!");
      return;
    }

    if (headImgOssInfo.state == 1) {
      DSToast.show(text: "头像正在上传中, 请稍后再提交");
      return;
    }

    if (headImg.isEmpty) {
      DSToast.show(text: "头像为空");
      return;
    }

    if (name.isEmpty) {
      DSToast.show(text: "姓名为空");
      return;
    }

    if (position.isEmpty) {
      DSToast.show(text: "职位为空");
      return;
    }

    int status = 0;

    if ((applyRequest.bNeedAudit ?? false) &&
        (applyRequest.parentUserId ?? "").isNotEmpty) {
      status = 1;
    }

    applyMerchantClerk(
      merchantCode: applyRequest.merchantCode,
      name: name,
      position: position,
      styleType: "business",
      company: company,
      phone: phone,
      addr: addr,
      wx: wx,
      clerkskinUrl: bgList.isNotEmpty ? bgList[0] : "",
      headimg: headImg,
      parentUserId: applyRequest.parentUserId,
      status: status,
      inviteStatus: 2,
      role: "1",
      loading: true,
    ).then((value) {
      if (value != null) {
        DSToast.show(text: "提交名片申请成功");
        Get.back<dynamic>(result: "refresh");
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }
}
