import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 动态列表
class BusinessCardNews extends StatelessWidget {
  ///
  const BusinessCardNews({Key? key}) : super(key: key);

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
      requestNetworkData: (int index) async {
        return Future.delayed(const Duration(milliseconds: 400));
      },
      firstRefresh: true,
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
    );
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(dynamic item, int index) {
    return Container();
  }
}
