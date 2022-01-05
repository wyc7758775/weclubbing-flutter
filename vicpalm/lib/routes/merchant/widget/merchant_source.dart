import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 货源
class MerchantSource extends StatelessWidget {
  ///
  const MerchantSource({Key? key, required this.merchantInfo})
      : super(key: key);

  /// 企业
  final CompanyInfo merchantInfo;

  @override
  Widget build(BuildContext context) {
    if ((merchantInfo.companyStatus?.product ?? 0) > 0 &&
        (merchantInfo.companyStatus?.productCount ?? 0) > 0) {
      if (merchantInfo.merchant?.template?.templateCode == "estate") {
        return DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(CompanyPageKeys.merchantSourceList,
                arguments: merchantInfo.merchant?.code ?? "");
          },
          child: Container(
            margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
            child: Row(
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 351 / 80,
                    child: Image.asset(
                        "assets/images/merchant/icon_merchant_source.png"),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      return DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(CompanyPageKeys.merchantSourceList,
              arguments: merchantInfo.merchant?.code ?? "");
        },
        child: Container(
          margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
              color: DSColors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                      "assets/images/merchant/icon_merchant_source_text.png",
                      height: 16),
                  const SizedBox(height: 4),
                  Text(
                    "${merchantInfo.companyStatus?.productCount ?? 0}款货源等待代理",
                    style: TextStyle(color: DSColors.black3, fontSize: 11),
                  )
                ],
              ),
              Text(
                "查看货源",
                style: TextStyle(color: DSColors.black6, fontSize: 12),
              ),
            ],
          ),
        ),
      );
    }
    return Container();
  }
}
