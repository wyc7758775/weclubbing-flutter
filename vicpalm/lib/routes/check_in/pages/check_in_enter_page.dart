import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_service_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/widgets/base_info_input.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/widgets/input_container.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/widgets/process_image.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

import 'package:com_weclubbing_vicpalm/routes/check_in/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/controllers/check_in_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart' as getx;

export 'package:com_weclubbing_vicpalm/routes/check_in/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 界面
@GetXRouteGetPage(
  name: CheckInPageKeys.checkInEnter,
  binding: CheckInBinding,
  middlewares: [
    MustSignIn,
  ],
)

/// 入驻资料填写页面
class CheckInEnterPageState extends StatelessWidget {
  /// 入驻类型
  late String checkInType;

  /// 选择要购买的增值服务
  late List<CheckInServiceListEntity> serviceList;

  /// 宽度
  final screenWidth = MediaQuery
      .of(getx.Get.context!)
      .size
      .width;

  /// 控制器
  final _checkInController = Get.put(CheckInController());

  ///构造
  CheckInEnterPageState() {
    final dynamic listParams = Get.arguments['servicesList'] ??
        <CheckInServiceListEntity>[];
    final dynamic typeParams = Get.arguments['checkInType'] ??
        CheckInConstantsKeys.merchantType;
    checkInType = typeParams as String;
    serviceList = listParams as List<CheckInServiceListEntity>;
  }

  ///页面内容
  Widget buildBody(BuildContext context) {
    return Container(
      height: double.infinity,
      width: screenWidth,
      color: DSColors.page_bg_color,
      child: SingleChildScrollView(
        child: Column(
          children: [
            ProcessImage(checkInType:checkInType),
            Container(
              color: DSColors.page_bg_color,
              child: InputContainer(
                child: BaseInfoInput(checkInType:checkInType),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? name = CheckInConstantsKeys.checkInTypeNameMap[checkInType];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DSNavBar(title: Text("$name入驻",
          style: const TextStyle(
              color: CustomTheme.naviBarTitleColor, //设置字体颜色
              fontSize: CustomTheme.fontSize18,
              fontFamily: CustomTheme.fontFamily //设置字体大小ß
          ))),
      body: buildBody(context),
    );
  }
}
