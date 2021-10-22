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
    return Container(
      height: 60,
      margin: const EdgeInsets.only(left: 12, right: 12, top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            width: 25,
            height: 25,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                color: DSColors.black3),
            child: Center(
              child: Icon(
                Icons.flag,
                color: DSColors.white,
                size: 18,
              ),
            ),
          ),
          Expanded(
            child: Text(
              "旗下精英",
              style: TextStyle(color: DSColors.black, fontSize: 14),
            ),
          ),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned(
                bottom: 0,
                left: 8,
                right: 8,
                child: Container(
                  height: 8,
                  color: DSColors.color_F8CA93,
                ),
              ),
              Row(
                children: [
                  Obx(() {
                    String countStr = "";
                    final isPartner = merchantInfo.role;
                    if (countParent <= 20 &&
                        isPartner != null &&
                        int.parse(isPartner) < 0) {
                      countStr = "1-20";
                    } else {
                      countStr = countParent.toString();
                    }
                    return Text(
                      countStr,
                      style: TextStyle(fontSize: 18, color: DSColors.black),
                    );
                  }),
                  Text(
                    "人",
                    style: TextStyle(fontSize: 12, color: DSColors.black),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
