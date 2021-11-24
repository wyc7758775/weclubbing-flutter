import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 动态列表
class BusinessCardNews extends StatelessWidget {
  ///
  BusinessCardNews({Key? key}) : super(key: key);

  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  ///
  Widget _buildBody(BuildContext context) {
    return DSList<dynamic>.list(
      primary: true,
      refreshable: false,
      padding: EdgeInsets.symmetric(
        horizontal: Get.context!.wbSize.s12,
        vertical: Get.context!.wbSize.s12,
      ),
      requestNetworkData: (int index) async =>
          _cardDetailController.getNewsListApi(index),
      firstRefresh: true,
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
    );
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(dynamic item, int index) {
    return Container(
      width: 353,
      height: 100,
      color: Colors.grey,
    );
  }
}
