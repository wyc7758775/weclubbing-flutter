import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 删除账户
@GetXRouteGetPage(name: SettingPageKeys.settingDeleteAccountAction)
class SettingDeleteAccountActionPage extends StatelessWidget {
  /// 构造
  const SettingDeleteAccountActionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_white,
      appBar: const DSNavBar(titleText: '账户注销'),
      body: Center(
        child: Column(
          children: [
            Column(
              children: [
                const SizedBox(height: 37),
                Image.asset(
                  'assets/images/setting/zhuxiao_phone.png',
                  width: 48,
                  height: 48,
                ),
                const SizedBox(height: 24),
                const Text("注销规则",
                    style: TextStyle(
                        color: Color(0xff27292B), //设置字体颜色
                        fontSize: 17,
                        fontWeight: CustomTheme.fontWeightBold //设置字体大小
                        )),
                const SizedBox(height: 15),
                Container(
                  width: MediaQuery.of(context).size.width - 48 * 2,
                  child: const Text(
                      "1.注销后您将无法登陆、使用账号。 \n\n2.注销后该账号的个人资料和历史信息(包括但 不限于用户名、头像、需求、订单记录、绑定 信息等)都将无法找回。 \n\n3.注销后您该账号已绑定的手机号、微信、微 博等账号关联将无法登陆至掌尚约平台，所有 关联信息将被清除。",
                      style: TextStyle(
                        color: Color(0xff27292B), //设置字体颜色
                        fontSize: 14, //设置字体大小
                      )),
                ),
              ],
              // )
            ),
            const SizedBox(height: 40),
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Container(
                alignment: Alignment.center,
                color: Color(0xff2E6DFF),
                width: MediaQuery.of(context).size.width - 24,
                height: 44,
                child: GestureDetector(
                  // color: Colors.blue,
                  onTap: () {
                    Get.toNamed<dynamic>(SettingPageKeys.settingDeleteAccount);
                  },
                  child: Text("申请注销",
                      style:
                          const TextStyle(color: Colors.white, fontSize: 16.0)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text("注销不可逆，请谨慎操作",
                style: TextStyle(
                  color: Color(0xffABB1B8), //设置字体颜色
                  fontSize: 14,
                )),
            const SizedBox(height: 55),
          ],
        ),
      ),
    );
  }
}
