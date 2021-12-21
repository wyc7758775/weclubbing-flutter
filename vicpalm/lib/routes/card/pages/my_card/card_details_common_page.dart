import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/12/20 15:19
/// 说明: 邀请合伙人item
class InvitePopupItem extends StatelessWidget {
  /// 邀请合伙人item
  InvitePopupItem({
    this.url = "assets/images/merchant/icon_merchant_call.png",
    this.onTap,
    this.text,
    Key? key,
  }) : super(key: key);

  ///
  String url;

  ///
  Function()? onTap;

  ///
  String? text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            DSImage.asset(
              url,
              width: 48,
              height: 48,
            ),
            SizedBox(
              height: context.wbSize.s6,
            ),
            Text(
              text ?? "邀请",
              maxLines: 1,
              style: context.t12,
            ),
          ],
        ),
      ),
    );
  }
}
