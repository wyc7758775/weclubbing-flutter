import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

@GetXRouteGetPage(name: IMPageKeys.imChatSet)

/// 主页聊天标签页
class IMChatSetPage extends GetView<dynamic> {
  ///
  const IMChatSetPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '群聊信息',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      width: 375,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Container(
                  //   width: MediaQuery.of(context).size.width,
                  //   height: 1,
                  //   color: DSColors.color_E5,
                  // ),
                  SizedBox(
                    height: 905,
                    child: Row(
                      children: [
                        DSImage.asset(
                          "assets/images/wallet/cardPay.png",
                          width: 20,
                        ),
                        const Text("改改改改"),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 8),
                    child: Column(
                      children: [],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
