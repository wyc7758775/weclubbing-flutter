import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/authentication_center_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/instruction_manual_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/instruction_manual_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/instruction_manual_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

@GetXRouteGetPage(
    name: SettingPageKeys.instructionManual, binding: InstructionManualBinding)
class InstructionManualPage extends GetView<dynamic> {
  /// 设置控制器
  final _authenticCenterController = Get.find<InstructionManualController>();

  // final _login = Get.put(SignController);

  var list = [
    '使用协议',
    '关于我们',
    '账户注销',
  ];

  void tapAction(int index, BuildContext context) {
    print(index);
    if (index == 0) {
      Get.toNamed<dynamic>(SettingPageKeys.applyAgreement);
    } else if (index == 1) {
      Get.toNamed<dynamic>(SettingPageKeys.aboutUs);
    } else {
      Get.toNamed<dynamic>(SettingPageKeys.accountCancel);
    }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("使用手册",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Column(
        children: [
          Expanded(
              child: ListView.separated(
                  padding: EdgeInsets.only(top: 10),
                  itemCount: list.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      color: Color(0xffF8F8F8),
                      height: 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () => tapAction(index, context),
                      child: Container(
                        color: Colors.white,
                        height: 48,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12, right: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                color: Colors.white,
                                width:
                                    MediaQuery.of(context).size.width - 24 - 15,
                                child: Text(list[index].toString(),
                                    style: const TextStyle(
                                      color: Color(0xff27292B), //设置字体颜色
                                      fontSize: 16, //设置字体大小
                                    )),
                              ),
                              Image.asset(
                                  "assets/images/setting/icon_forward.png",
                                  width: 15,
                                  height: 15)
                            ],
                          ),
                        ),
                      ),
                    );
                    //Text("${index}");
                  })),
        ],
      ),
      // ),
    );
  }
}
