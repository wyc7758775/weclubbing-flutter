import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/qualification_and_identity_certification_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/12/14 10:43
/// 说明: 邀请智能名片
class InviteIntelligentCardController extends GetxController {
  /// 初始化邀请智能名片
  InviteIntelligentCardController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 基础信息
  final basisInfo = List.generate(5, (index) => TextEditingController());

  /// 行业分类
  final _category = TagTreeSubsSubs().obs;

  /// 获取行业分类
  TagTreeSubsSubs get category => _category.value;

  /// 设置行业分类
  set category(TagTreeSubsSubs value) {
    _category(value);
  }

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

  /// 头像-临时上传列表
  final _headImgOssInfo = FileInfo(state: 0).obs;

  /// 获取头像-临时上传列表
  FileInfo get headImgOssInfo => _headImgOssInfo.value;

  /// 设置头像-临时上传列表
  set headImgOssInfo(FileInfo value) {
    _headImgOssInfo(value);
    _headImgOssInfo.refresh();
  }

  /// 头像
  final _headImg = "".obs;

  /// 获取头像
  String get headImg => _headImg.value;

  /// 设置头像
  set headImg(String value) {
    _headImg(value);
  }
}
