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
        titleText: '设置',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      width: 375,
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: DSColors.black,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(
            width: 60,
          ),
          Container(
            width: 375,
            height: 80,
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: DSColors.black,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                DSText(
                  data: '嘻嘻嘻嘻嘻哈哈哈',
                  style: TextStyle(color: DSColors.black, fontSize: 14),
                  textAlign: TextAlign.left,
                ),
                DSText(
                  data: '嘻嘻嘻嘻嘻哈哈哈',
                  style: TextStyle(color: DSColors.black, fontSize: 14),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
          Container(
            width: 375,
            height: 150,
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: DSColors.black,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/images/ic_launcher_ios.jpg',
                      width: 38,
                      height: 38,
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DSText(
                          data: '嘻嘻嘻嘻嘻哈哈哈',
                          style: TextStyle(color: DSColors.black, fontSize: 14),
                          textAlign: TextAlign.left,
                        ),
                        DSText(
                          data: '嘻嘻嘻嘻嘻哈哈哈',
                          style: TextStyle(color: DSColors.black, fontSize: 14),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                    Expanded(child: Container()),
                    Image.asset(
                      'assets/images/ic_launcher_ios.jpg',
                      width: 38,
                      height: 38,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
