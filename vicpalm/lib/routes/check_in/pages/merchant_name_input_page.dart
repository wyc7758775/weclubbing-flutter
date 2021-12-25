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
  name: CheckInPageKeys.merchantNameInput,
  binding: CheckInBinding,
  middlewares: [
    MustSignIn,
  ],
)

/// 企业名填写页面
class MerchantNameInputPage extends StatefulWidget {
  ///构造
  const MerchantNameInputPage({Key? key}) : super(key: key);

  @override
  _MerchantNameInputPageState createState() => _MerchantNameInputPageState();
}

class _MerchantNameInputPageState extends State<MerchantNameInputPage> {
  /// 企业名称
  late String name;

  /// 短名称
  late String shortName;

  /// 企业名称
  TextEditingController nameController = TextEditingController();

  /// 企业简称
  TextEditingController shortNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final dynamic nameParams = Get.arguments['name'] ?? "";
    final dynamic shortNameParams = Get.arguments['shortName'] ?? "";
    name = nameParams as String;
    shortName = shortNameParams as String;

    nameController.text = name;
    shortNameController.text = shortName;
  }

  ///页面内容
  Widget buildBody(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 10),
      height: double.infinity,
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '企业全称',
            style: TextStyle(
              fontSize: CustomTheme.fontSize16,
              color: DSColors.color_37424D,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            alignment: Alignment.centerLeft,
            height: 48,
            decoration: BoxDecoration(
              border: Border.all(color: DSColors.color_EE),
              borderRadius: BorderRadius.circular(6),
            ),
            child: TextField(
              controller: nameController,
              maxLength: 20,
              style: TextStyle(
                  color: DSColors.black3, fontSize: CustomTheme.fontSize12),
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: "请填写全称（必填）",
                  hintStyle: TextStyle(
                      color: DSColors.color_CC,
                      fontSize: CustomTheme.fontSize14),
                  contentPadding: EdgeInsets.zero),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '企业简称',
            style: TextStyle(
              fontSize: CustomTheme.fontSize16,
              color: DSColors.color_37424D,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            alignment: Alignment.centerLeft,
            height: 48,
            decoration: BoxDecoration(
              border: Border.all(color: DSColors.color_EE),
              borderRadius: BorderRadius.circular(6),
            ),
            child: TextField(
              controller: shortNameController,
              maxLength: 8,
              style: TextStyle(
                  color: DSColors.black3, fontSize: CustomTheme.fontSize12),
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: "简称方便名称过长时展示（选填）",
                  hintStyle: TextStyle(
                      color: DSColors.color_CC,
                      fontSize: CustomTheme.fontSize14),
                  contentPadding: EdgeInsets.zero),
            ),
          ),
        ],
      ),
    );
  }

  ///保存按钮
  void saveOnPress() {
    // 返回携带参数
    Get.back(result: {
      "name": nameController.text,
      "shortName": shortNameController.text
    });
  }

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DSNavBar(
        title: const Text("企业名称",
            style: TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
                )),
        actions: [
          DSTouchable(
            onPress: saveOnPress,
            child: Text(
              '保存',
              style: TextStyle(
                  color: DSColors.main_color_blue,
                  fontSize: CustomTheme.fontSize14),
            ),
          )
        ],
      ),
      body: buildBody(context),
    );
  }
}
