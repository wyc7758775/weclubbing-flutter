import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 合伙人
class MerchantPartner extends StatelessWidget {
  ///
  const MerchantPartner({Key? key, required this.merchantInfo})
      : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  @override
  Widget build(BuildContext context) {
    bool showApply = false;
    //非自己的店，没申请过，非公共事务
    if (merchantInfo?.merchant?.userId == Get.find<UserController>().userId) {
      showApply = false;
    }
    if (Get.find<UserController>().userInfo.merchantType == 'official' ||
        (Get.find<UserController>().userInfo.merchantType == 'merchant' &&
            Get.find<UserController>().userInfo.official == 1)) {
      showApply = false;
    }

    if (showApply) {
      return Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: DSColors.primaryColor.withOpacity(0.2),
        ),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 10),
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  color: DSColors.primaryColor),
              child: Center(
                child: Icon(
                  Icons.star,
                  color: DSColors.white,
                  size: 10,
                ),
              ),
            ),
            Expanded(
              child: Text(
                "申请成为合伙人",
                style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 18,
              color: DSColors.primaryColor,
            )
          ],
        ),
      );
    } else {
      return Container();
    }
  }
}
