import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 企业精英
class MerchantElite extends StatefulWidget {
  ///
  const MerchantElite({Key? key, required this.merchantInfo}) : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  @override
  _MerchantEliteState createState() => _MerchantEliteState();
}

class _MerchantEliteState extends State<MerchantElite> {
  final countParent = 0.obs;
  final controller = Get.find<CompanyController>();

  @override
  void initState() {
    super.initState();

    /// 旗下精英数
    controller
        .getMerchantElitesCount(
            merchantCode: widget.merchantInfo.merchant?.code ?? "")
        .then((value) {
      countParent(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    String countStr = "";
    final isPartner = widget.merchantInfo.role;
    if (countParent <= 20 && isPartner != null && int.parse(isPartner) < 0) {
      countStr = "1-20";
    } else {
      countStr = countParent.toString();
    }

    if (widget.merchantInfo.merchant?.merchantType ==
        SettleTypeKeys.personal365store) {
      return Container();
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
