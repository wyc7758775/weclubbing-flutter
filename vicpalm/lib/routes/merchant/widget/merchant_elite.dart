import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 企业精英
class MerchantElite extends StatelessWidget {
  ///
  const MerchantElite(
      {Key? key, required this.merchantInfo, required this.countParent})
      : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 企业精英人数
  final int countParent;

  @override
  Widget build(BuildContext context) {
    String countStr = "";
    final isPartner = merchantInfo.role;
    if (countParent <= 20 && isPartner != null && int.parse(isPartner) < 0) {
      countStr = "1-20";
    } else {
      countStr = countParent.toString();
    }

    return Container(
      height: 68,
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/images/merchant/ic_merchant_elite.png",
            width: 39,
          ),
          Expanded(
            child: Container(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                countStr.toString(),
                style: TextStyle(fontSize: 18, color: DSColors.black),
              ),
              Text(
                "人",
                style: TextStyle(fontSize: 16, color: DSColors.black),
              ),
            ],
          )
        ],
      ),
    );
  }
}
