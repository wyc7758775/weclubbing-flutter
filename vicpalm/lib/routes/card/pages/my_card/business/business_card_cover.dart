import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商务名片详情中 名片卡片封面
class BusinessCardCover extends StatelessWidget {
  ///
  BusinessCardCover({Key? key, this.cardDetail}) : super(key: key);

  /// 名片详情
  final CardInfoResponseData? cardDetail;

  /// 商务名片 控制器
  final _businessCardController = Get.put(BusinessCardController());

  @override
  Widget build(BuildContext context) {
    final _safe = MediaQuery.of(context).padding.top;
    final _windowsWidth = MediaQuery.of(context).size.width;

    return Container(
      width: _windowsWidth,
      height: 201,
      margin: EdgeInsets.only(top: _safe + 42),
      child: Center(
        child: Container(
          width: 351,
          height: 201 + 16,
          margin: const EdgeInsets.only(top: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: NetworkImage(cardDetail?.clerkskinUrl ?? ''),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [_buildCard()],
          ),
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Stack(
      children: [
        _buildNavMerchantIndex(),
        _buildCardBox(),
      ],
    );
  }

  Widget _buildNavMerchantIndex() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        DSTouchable(
          onPress: () {
            _businessCardController.navMerchant(cardDetail?.merchantCode ?? '');
          },
          child: Container(
            width: 84,
            height: 34,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  topRight: Radius.circular(12)),
              color: const Color(0xff222327).withAlpha(200),
            ),
            child: const Center(
              child: Text('进入企业', style: TextStyle(color: Colors.white)),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildCardBox() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 16,
        ),
        _buildProfile(),
        _buildInfo()
      ],
    );
  }

  Widget _buildProfile() {
    return Row(
      children: [
        const SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: Colors.yellow, width: 1, style: BorderStyle.solid)),
          child: ProfileImage(
            src: cardDetail?.headimg ?? '',
            width: 66,
            height: 66,
          ),
        ),
        const SizedBox(width: 12),
        _buildLinkInfo()
      ],
    );
  }

  Widget _buildLinkInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(cardDetail?.name ?? '数据异常',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        Text(
          '电话：${cardDetail?.phone ?? '*********'}',
          style: const TextStyle(
              fontSize: 15,
              color: Color(0xff613A00),
              fontWeight: FontWeight.w500),
        ),
        Text(
          '微信：${cardDetail?.wx ?? '*********'}',
          style: const TextStyle(
              fontSize: 15,
              color: Color(0xff613A00),
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 12,
        ),
        Row(
          children: [
            const SizedBox(
              width: 12,
            ),
            Text(
              cardDetail?.position ?? '数据异常',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xff613A00),
              ),
            ),
          ],
        ),
        Row(
          children: [
            const SizedBox(
              width: 12,
            ),
            Text(
              '公司：${cardDetail?.company ?? '数据异常'}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xff613A00),
              ),
            ),
          ],
        ),
        _buildAddress(),
      ],
    );
  }

  Widget _buildAddress() {
    if (cardDetail?.merchantType == '365') {
      return const SizedBox.shrink();
    }
    final String addr = cardDetail?.merchantAddr ?? cardDetail?.addr ?? '';
    return Row(
      children: [
        const SizedBox(
          width: 12,
        ),
        SizedBox(
          width: 260,
          child: Expanded(
              child: Text.rich(TextSpan(children: [
            TextSpan(
              text: '地址：${addr ?? '数据异常'}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xff613A00),
              ),
            ),
            const WidgetSpan(
                child: SizedBox(
              width: 8,
            )),
            WidgetSpan(
              child: DSTouchable(
                  onPress: () => _businessCardController.navMap(cardDetail),
                  child: Container(
                    width: 36,
                    height: 18,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: Colors.yellow,
                            width: 1,
                            style: BorderStyle.solid)),
                    child: const Center(
                      child: Text(
                        '导航',
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                    ),
                  )),
            )
          ]))),
        )
      ],
    );
  }
}
