import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/phone_ac_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/phone_ac_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/phone_ac_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: SettingPageKeys.settingPhoneAuthentication, binding: PhoneACBinding)
class SettingPhoneAuthenticationPage extends GetView<PhoneACController> {
  ///
  const SettingPhoneAuthenticationPage({Key? key}) : super(key: key);

  ///
  Map<String, dynamic> get dic => Get.parameters;

  ///
  dynamic get model => Get.arguments as dynamic;

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("手机认证",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 37),
            Image.asset(
              'assets/images/setting/zhuxiao_phone.png',
              width: 48,
              height: 48,
            ),
            const SizedBox(height: 24),
            Text(
                ((model is PersonalAcEntity) &&
                        (model as PersonalAcEntity).status == 2)
                    ? "已认证的手机号码"
                    : (((model is PersonalAcEntity) &&
                            (model as PersonalAcEntity).status == 1)
                        ? "审核中"
                        : "审核不通过"),
                style: TextStyle(
                  color: Color(0xff27292B), //设置字体颜色
                  fontSize: 15, //设置字体大小
                )),
            const SizedBox(height: 15),
            Container(width: 160, height: 0.5, color: Color(0xffeeeeee)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon(Icons.phone,color: Colors.blue,size: 14.0,),
                // Image.asset('assets/images/ic_launcher_android.png',width: 13,height: 16),
                Text(userInfo.phone.toString(),
                    style: TextStyle(
                      color: Color(0xff2E6DFF), //设置字体颜色
                      fontSize: 20, //设置字体大小
                    ))
              ],
            ),
            const SizedBox(height: 8),
            Container(width: 160, height: 0.5, color: Color(0xffeeeeee)),
            const SizedBox(height: 40),
            Container(
              // margin: EdgeInsets.only(top: 50),
              width: MediaQuery.of(context).size.width - 32,
              height: 44,
              child: GestureDetector(
                // color: Colors.blue,
                onTap: () =>
                    // Navigator.pop(context, "我是返回值"),
                    Get.toNamed<dynamic>(
                        SettingPageKeys.settingPhoneAuthenticationAction),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    width: MediaQuery.of(context).size.width - 24,
                    height: 44,
                    alignment: Alignment.center,
                    color: Color(0xff2E6DFF),
                    child: Text("更换手机号码",
                        style: const TextStyle(
                            color: Colors.white, fontSize: 15.0)),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
