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
          // Container(
          //   height: 50,
          //   color: DSColors.white,
          //   child: Row(
          //     children: [
          //       const SizedBox(
          //         width: 10,
          //       ),
          //       DSText(
          //         data: '设置为默认地址',
          //         style: TextStyle(color: DSColors.black, fontSize: 14),
          //       ),
          //       Expanded(child: Container()),
          //       Obx(
          //         () => DSSwitch(
          //           onChange: ({required bool value}) {
          //             // _editAddressController.changeDefault(value);
          //           },
          //           value: true,
          //           // value: _editAddressController.switchValues,
          //         ),
          //       ),
          //       const SizedBox(
          //         width: 10,
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
