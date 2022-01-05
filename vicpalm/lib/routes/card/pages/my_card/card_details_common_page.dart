import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_invite_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/31 16:34
/// 说明:
class CardDetailsCommonPage {
  /// 邀请合伙人
  static void inviteShow({
    required InvitePartnersRequest data,
  }) {
    final BuildContext context = Get.context!;
    final res = InviteShowPage(
      data: data,
    );
    showModalBottomSheet<Widget>(
      context: context,
      enableDrag: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      builder: (BuildContext context) {
        return res;
      },
    );
  }
}

/// create by 韦斌 on 2021/12/31 16:44
/// 说明: 邀请合伙人界面
class InviteShowPage extends StatefulWidget {
  /// 邀请合伙人界面
  const InviteShowPage({
    required this.data,
    Key? key,
  }) : super(key: key);

  ///
  final InvitePartnersRequest data;

  @override
  State<InviteShowPage> createState() => _InviteShowPageState();
}

class _InviteShowPageState extends State<InviteShowPage> {
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 分享参数
  final _shareCallback0 = ShareCallbackEntity().obs;

  /// 分享参数
  final _shareCallback2or3 = ShareCallbackEntity().obs;

  @override
  void initState() {
    super.initState();
    if (widget.data.role == 2 || widget.data.role == 3) {
      handleShareData(
        role: "1",
        callBack: (value) {
          _shareCallback2or3(value);
        },
      );
    }

    handleShareData(
      role: "0",
      callBack: (value) {
        _shareCallback0(value);
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 处理分享参数
  void handleShareData({
    String role = "0",
    Function(ShareCallbackEntity result)? callBack,
  }) {
    if (widget.data.merchantCode == null) {
      DSToast.show(text: "商家code为空, 未能生成分享参数");
    }

    _shareController.getShareParams(
      model: ShareInviteEntity(
        role: role,
        userId: _userController.userId,
        merchantCode: widget.data.merchantCode,
        clerkCode: _userController.userInfo.code,
      ),
      path: SharePath.mini,
      type: ShareType.invite,
      callBack: callBack,
    );
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.data.role;
    final merchantCode = widget.data.merchantCode;
    final title = widget.data.title;
    final image = widget.data.image;

    return Container(
      padding: EdgeInsets.only(
        top: context.wbSize.s20,
        bottom: MediaQuery.of(context).padding.bottom + context.wbSize.s24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (role == 2 || role == 3)
                InvitePopupItem(
                  text: "事业合伙人海报",
                  url: "assets/images/share/sharePoster@3x.png",
                  onTap: () {
                    Get.back<dynamic>();
                    Get.toNamed<dynamic>(
                      CardPageKeys.invitePartners,
                      arguments: {
                        "item": InvitePartnersRequest(
                          role: 1,
                          merchantCode: merchantCode,
                          isShowRolesStatus: 2,
                        ),
                      },
                    );
                  },
                ),
              InvitePopupItem(
                text: "共享合伙人海报",
                url: "assets/images/share/sharePoster@3x.png",
                onTap: () {
                  Get.back<dynamic>();
                  Get.toNamed<dynamic>(
                    CardPageKeys.invitePartners,
                    arguments: {
                      "item": InvitePartnersRequest(
                        role: 0,
                        merchantCode: merchantCode,
                        isShowRolesStatus: 1,
                      ),
                    },
                  );
                },
              ),
              if (role == 2 || role == 3)
                InvitePopupItem(
                  text: "邀请事业合伙人",
                  url: "assets/images/share/IMBusinessManager.png",
                  onTap: () {
                    if ((_shareCallback2or3.value.webPageUrl ?? "")
                            .isNotEmpty &&
                        (_shareCallback2or3.value.userName ?? "").isNotEmpty) {
                      ShareUtil().shareMiniProgram(
                        webPageUrl: _shareCallback2or3.value.webPageUrl!,
                        userName: _shareCallback2or3.value.userName!,
                        title: title,
                        image: image,
                      );
                    } else {
                      DSToast.show(text: "分享参数未生成,请稍后");
                    }
                  },
                ),
              InvitePopupItem(
                text: "邀请共享合伙人",
                url: "assets/images/share/IMsalesman.png",
                onTap: () {
                  if ((_shareCallback0.value.webPageUrl ?? "").isNotEmpty &&
                      (_shareCallback0.value.userName ?? "").isNotEmpty) {
                    ShareUtil().shareMiniProgram(
                      webPageUrl: _shareCallback0.value.webPageUrl!,
                      userName: _shareCallback0.value.userName!,
                      title: title,
                      image: image,
                    );
                  } else {
                    DSToast.show(text: "分享参数未生成,请稍后");
                  }

                  // ShareUtil().shareMiniProgram(source: pngBytes);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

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
