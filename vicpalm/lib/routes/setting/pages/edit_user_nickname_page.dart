import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 修改用户昵称页面
@GetXRouteGetPage(
  name: SettingPageKeys.settingEditUserNickname,
  binding: SettingBinding,
  middlewares: [
    MustSignIn,
  ],
)
class SettingEditUserNicknamePage extends StatefulWidget {
  /// 构造
  const SettingEditUserNicknamePage({Key? key}) : super(key: key);

  @override
  _SettingEditUserNicknamePageState createState() =>
      _SettingEditUserNicknamePageState();
}

class _SettingEditUserNicknamePageState
    extends State<SettingEditUserNicknamePage> {
  /// 设置控制器
  final controller = Get.find<SettingController>();

  @override
  void dispose() {
    super.dispose();
    controller.resetEditTextControllerValue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '修改昵称'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    clipBehavior: Clip.hardEdge,
                    child: AutoHideKeyboard.single(
                      child: TextField(
                        controller: controller.editUserNicknameTextController,
                        maxLines: 1,
                        style: context.t15.color_grey2(context),
                        maxLength: 50,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          helperStyle: context.t12.color_grey3(context),
                          helperText: '昵称为2-12字符长度',
                          contentPadding: const EdgeInsets.all(12),
                          counterText: '',
                          hintText: '编辑个人昵称',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: context.color_grey4),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: context.color_grey4),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                BorderSide(color: context.color_primary),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: DSButton(
                text: '保存',
                type: DSButtonType.primary,
                size: DSButtonSize.large,
                mainAxisSize: MainAxisSize.max,
                onPress: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _save() {
    controller.changeUserProfile(validNickname: true);
  }
}
