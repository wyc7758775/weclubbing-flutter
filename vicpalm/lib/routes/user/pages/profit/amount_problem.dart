import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 金额问题
@GetXRouteGetPage(name: UserPageKeys.amountProblem)
class AmountProblem extends StatelessWidget {
  ///
  const AmountProblem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(color: DSColors.black),
      appBarColor: DSColors.white,
      leadingColor: DSColors.black,
      titleLabel: "金额问题",
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: const WebView(
          initialUrl:
              "https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/about_wallets.html",
        ),
      ),
    );
  }
}
