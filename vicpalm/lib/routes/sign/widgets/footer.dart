import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 登录公共尾部
class SignFooter extends StatelessWidget {
  /// 构造
  const SignFooter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          DSText(
            data: '©2021 VICPALM TECHNOLOGY Co.,Ltd.',
            type: DSTextType.caption2,
          ),
          SizedBox(height: 20),
          DSText(
            data: '软件版本号${AppConfig.appVersion}',
            type: DSTextType.caption2,
          ),
        ],
      ),
    );
  }
}
