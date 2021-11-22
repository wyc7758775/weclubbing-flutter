import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 商品列表
class BusinessCardProduct extends StatelessWidget {
  ///
  const BusinessCardProduct({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  ///
  Widget _buildBody(BuildContext context) {
    return DSList<dynamic>.list(
      primary: true,
      refreshable: false,
      // header: _header(),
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

  Widget _header() {
    return Container(width: 353, height: 80, color: Colors.red);
  }

  Widget _placeholderBuilder(dynamic item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(dynamic item, int index) {
    return Container();
  }
}
