import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 合伙人动态
class MerchantPartnerNews extends StatelessWidget {
  ///
  const MerchantPartnerNews({Key? key, required this.merchantInfo})
      : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  @override
  Widget build(BuildContext context) {
    if (merchantInfo.merchant?.merchantType ==
        SettleTypeKeys.personal365store) {
      return Container();
    }

    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(CompanyPageKeys.merchantPartnerNews,
            arguments: merchantInfo.merchant?.code ?? "");
      },
      child: Container(
        height: 70,
        margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "合伙人动态",
                    style: TextStyle(
                        fontSize: 14,
                        color: DSColors.primaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    "查看当日最热合伙人等",
                    style: TextStyle(fontSize: 12, color: DSColors.black),
                  ),
                ],
              ),
            ),
            DSTouchable(
                child: DSText(
              data: "查看动态",
              style: TextStyle(color: DSColors.black9),
            )),
          ],
        ),
      ),
    );
  }
}
