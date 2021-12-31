import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_password_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 修改密码
@GetXRouteGetPage(
  name: SettingPageKeys.settingChangePassword,
  binding: SettingPasswordBinding,
)
class SettingChangePasswordPage extends StatefulWidget {
  /// 构造
  const SettingChangePasswordPage({Key? key}) : super(key: key);

  @override
  _SettingEditUserNicknamePageState createState() =>
      _SettingEditUserNicknamePageState();
}

class _SettingEditUserNicknamePageState
    extends State<SettingChangePasswordPage> {
  /// 控制器
  final controller = Get.find<SettingPasswordController>();

  /// 旧密码
  String oldPassword = '';

  /// 新密码
  String newPassword = '';

  /// 新密码
  String newPassword2 = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: DSNavBar(
        titleText: '修改密码',
        actions: [
          DSTouchable(
            onPress: () {
              Get.toNamed<void>(SignPageKeys.signResetPassword);
            },
            child: Text(
              '重置密码',
              style: context.t14.color_primary(context),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: DSCellTheme.merge(
        data: const DSCellThemeData(
          padding: EdgeInsets.only(top: 4, bottom: 4, right: 4),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 12),
              DSCellGroup(
                children: [
                  DSCell(
                    border: false,
                    titleWidget: Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '原密码',
                            style: context.t15.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            child: TextField(
                              obscureText: true,
                              autocorrect: false,
                              enableSuggestions: false,
                              scrollPadding: EdgeInsets.zero,
                              keyboardType: TextInputType.visiblePassword,
                              maxLength: 16,
                              maxLines: 1,
                              style: context.t15.color_grey2(context),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                counterText: '',
                                hintText: '请输入原密码(6-18位字符)',
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                oldPassword = value;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DSCellGroup(
                children: [
                  DSCell(
                    titleWidget: Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '新密码',
                            style: context.t15.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            child: TextField(
                              obscureText: true,
                              autocorrect: false,
                              enableSuggestions: false,
                              scrollPadding: EdgeInsets.zero,
                              keyboardType: TextInputType.visiblePassword,
                              maxLength: 16,
                              maxLines: 1,
                              style: context.t15.color_grey2(context),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                counterText: '',
                                hintText: '请输入新密码(6-18位字符)',
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                newPassword = value;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  DSCell(
                    border: false,
                    titleWidget: Row(
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '确认密码',
                            style: context.t15.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            child: TextField(
                              obscureText: true,
                              autocorrect: false,
                              enableSuggestions: false,
                              scrollPadding: EdgeInsets.zero,
                              keyboardType: TextInputType.visiblePassword,
                              maxLength: 16,
                              maxLines: 1,
                              style: context.t15.color_grey2(context),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                counterText: '',
                                hintText: '请输入确认密码(6-18位字符)',
                                border: InputBorder.none,
                              ),
                              onChanged: (value) {
                                newPassword2 = value;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DSButton(
                  text: '修改密码',
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  onPress: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    controller.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
      newPassword2: newPassword2,
    );
  }
}
