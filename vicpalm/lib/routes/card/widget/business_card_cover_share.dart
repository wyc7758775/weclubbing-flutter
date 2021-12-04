import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_color_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 分享出去的封面
class BusinessCardCoverShare extends StatelessWidget {
  ///
  BusinessCardCoverShare({Key? key, required this.cardDetail})
      : super(key: key);

  ///
  final CardInfoResponseData cardDetail;

  /// 名片主题控制器
  /// 长短高必须是按照5：4固定比例
  final _businessCardColor = Get.find<BusinessCardColorsController>();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 168,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(cardDetail.clerkskinUrl ?? ''),
          fit: BoxFit.cover,
        ),
        color: Colors.blue,
      ),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: Get.context!.wbSize.s20,
            ),
            _buildProfileInfo(),
            _buildCardInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfo() {
    Color mainColor =
        _businessCardColor.getMainColor(cardDetail.styleId ?? 'blue');

    return Row(
      children: [
        SizedBox(
          width: Get.context!.wbSize.s12,
        ),
        ProfileImage(
          src: cardDetail.headimg ?? '',
          width: 40,
          height: 40,
          borderRadius: Get.context!.wbSize.radius8,
        ),
        SizedBox(
          width: Get.context!.wbSize.s8,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              cardDetail.name ?? '',
              style: Get.context!.t14.fw500.copyWith(color: mainColor),
            ),
            SizedBox(
              height: Get.context!.wbSize.s4,
            ),
            Text(
              cardDetail.position ?? '',
              style: Get.context!.t11.fw500.copyWith(color: mainColor),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCardInfo() {
    final String addr = cardDetail.merchantAddr ?? cardDetail.addr ?? '';
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
      child: Column(
        children: [
          SizedBox(
            height: Get.context!.wbSize.s8,
          ),
          _buildCell('微信:', cardDetail.phone ?? ''),
          SizedBox(
            height: Get.context!.wbSize.s8,
          ),
          _buildCell('公司:', cardDetail.company ?? ''),
          SizedBox(
            height: Get.context!.wbSize.s8,
          ),
          _buildCell('地址:', addr),
        ],
      ),
    );
  }

  ///
  Widget _buildCell(String name, String value) {
    Color mainColor =
        _businessCardColor.getMainColor(cardDetail.styleId ?? 'blue');
    TextStyle fontStyle = Get.context!.t11.fw500.copyWith(color: mainColor);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: fontStyle,
        ),
        SizedBox(
          width: Get.context!.wbSize.s4,
        ),
        SizedBox(
          width: 150,
          child: Text(
            value,
            style: fontStyle.copyWith(height: 1.2),
          ),
        )
      ],
    );
  }
}
