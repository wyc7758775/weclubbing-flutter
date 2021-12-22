import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/11/11 19:53
/// 说明: 临时名片列表item
class TemporaryCardItem extends StatelessWidget {
  /// 临时名片列表item
  TemporaryCardItem({
    required this.id,
    this.headImg,
    this.name,
    this.phone,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 头像
  final String? headImg;

  /// 名字
  final String? name;

  /// 电话
  final String? phone;

  /// 临时名片id
  final int id;

  /// 点击事件
  Function()? onTap;

  final _temporaryCardController = Get.find<TemporaryCardController>();

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: onTap,
      child: Container(
        padding: EdgeInsets.all(DSCommonStyles.spacingSm),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
        ),
        child: Row(
          children: [
            AvatarPreview(
              width: 68,
              height: 68,
              src: headImg,
              isPreview: true,
            ),
            SizedBox(
              width: DSCommonStyles.spacingSm,
            ),
            Expanded(
              child: SizedBox(
                height: 68,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name ?? "",
                            style: Get.context!.t15.fw400.color_27292b(context),
                          ),
                        ),
                        DSButton(
                          plain: true,
                          onPress: () {
                            _temporaryCardController.handleChange(id);
                            return;
                          },
                          child: Icon(
                            Icons.more_vert,
                            size: context.wbSize.iconSize20,
                            color: DSColors.black,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      phone ?? "",
                      style: Get.context!.t12.fw400.color_27292b(context),
                    ),
                    Text(
                      "快去邀请对方领取智能名片，入驻掌创人生",
                      style: Get.context!.t12.fw400.color_27292b(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
