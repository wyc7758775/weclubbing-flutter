import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';

/// 简单播放器
@GetXRouteGetPage(name: BasePageKeys.notFind)
class NotFindPage extends StatelessWidget {
  ///
  const NotFindPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: '未找到相关页面'),
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_white,
      body: Container(
        alignment: Alignment.center,
        child: DSLoaderWidget.error(
          text: '未找到相关页面',
          reloadText: '返回',
          textStyle: context.t15.color_black(context),
          reloadTextStyle: context.t15.color_primary(context),
          onReload: () {
            Get.back<void>();
          },
        ),
      ),
    );
  }
}
