import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_color_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_merchants_bind_clerk_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/card/animated_spread_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:dash_painter/dash_decoration.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商务名片详情中 名片卡片封面
class BusinessCardCover extends StatelessWidget {
  ///
  BusinessCardCover({Key? key, this.cardDetail}) : super(key: key);

  /// 名片详情
  final CardInfoResponseData? cardDetail;

  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  /// 名片主题控制器
  final _businessCardColor = Get.put(BusinessCardColorsController());

  @override
  Widget build(BuildContext context) {
    final _safe = MediaQuery.of(context).padding.top;
    final _windowsWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Container(
          width: _windowsWidth,
          height: 201,
          margin: EdgeInsets.only(top: _safe + 42),
          child: Obx(
            () => Center(
              child: Container(
                width: 351,
                height: 201 + 16,
                margin: const EdgeInsets.only(top: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(context.wbSize.radius12),
                    bottom: Radius.circular(
                      !_businessCardController.isShowMerchantList
                          ? context.wbSize.radius12
                          : 0,
                    ),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(cardDetail?.clerkskinUrl ?? ''),
                    fit: BoxFit.cover,
                  ),
                  color: Colors.blue,
                ),
                child: _buildCard(),
              ),
            ),
          ),
        ),
        _buildMerchantList(context),
      ],
    );
  }

  Widget _buildCard() {
    return Stack(
      children: [
        _buildNavMerchantIndex(),
        _buildCollect(),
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
            // _businessCardController.navMerchant(cardDetail?.merchantCode ?? '');
            _businessCardController.navRoutes<String>(
              BusinessCardRouteKeys.merchantIndex,
            );
          },
          child: Container(
            width: 84,
            height: 34,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: _businessCardColor
                  .getNavMerchantIndexBgColor(cardDetail?.styleId ?? 'blue'),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Icon(
                    WBIcons.icon_real_estate_outline,
                    size: Get.context!.wbSize.iconSize16,
                    color: const Color(0xffE6C3A0),
                  ),
                  SizedBox(
                    width: Get.context!.wbSize.s4,
                  ),
                  Text(
                    'go_to_merchant_index'.tr,
                    style: Get.context!.t12.fw400
                        .color_white(Get.context!)
                        .copyWith(
                          color: const Color(0xffE6C3A0),
                        ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildCollect() {
    return Obx(() {
      if (_cardDetailController.isMind) {
        return const SizedBox.shrink();
      }
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                onPress: _cardDetailController.handleFollow,
                child: Container(
                  width: Get.context!.wbSize.iconSize44,
                  height: Get.context!.wbSize.iconSize44,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12)),
                    // color: Color(0x11f3f3f3),
                    color: Color(0x91535E6E),
                  ),
                  child: Center(
                    child: _cardDetailController.isFollow
                        ? DSIcon(
                            size: Get.context!.wbSize.iconSize24,
                            icon: WBIcons.icon_back_fill,
                            color: Colors.white,
                          )
                        : DSIcon(
                            size: Get.context!.wbSize.iconSize24,
                            icon: WBIcons.icon_forward_fill,
                            color: Colors.white,
                          ),
                  ),
                ),
              )
            ],
          ),
        ],
      );
    });
  }

  Widget _buildCardBox() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 16,
        ),
        _buildProfile(),
        _buildInfo(null),
      ],
    );
  }

  Widget _buildProfile() {
    return Obx(
      () => Row(
        children: [
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: _businessCardColor.getMainColor(
                      _cardDetailController.cardDetails.styleId ?? 'blue'),
                  width: 1,
                  style: BorderStyle.solid),
            ),
            child: AvatarPreview(
              src: cardDetail?.headimg ?? '',
              width: 66,
              height: 66,
            ),
          ),
          const SizedBox(width: 12),
          _buildLinkInfo()
        ],
      ),
    );
  }

  /// todo: 展开关联企业列表的按钮可点击区域太小了
  Widget _buildLinkInfo() {
    return Obx(() {
      Color mainColor = _businessCardColor
          .getMainColor(_cardDetailController.cardDetails.styleId ?? 'blue');

      final TextStyle fontStyles =
          Get.context!.t15.fw500.copyWith(color: mainColor);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cardDetail?.name ?? 'dataError'.tr,
            style: Get.context!.t18.fw500.copyWith(color: mainColor),
          ),
          SizedBox(
            height: Get.context!.wbSize.s4,
          ),
          Text(
            '${'phone'.tr}：${_businessCardController.cardPhone}',
            style: fontStyles,
          ),
          SizedBox(
            height: Get.context!.wbSize.s4,
          ),
          SizedBox(
            width: 230,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${'wx'.tr}：${_businessCardController.cardWx}',
                  style: fontStyles,
                ),
                if (_cardDetailController.merchantListBindClerk.isEmpty)
                  const SizedBox()
                else
                  DSIcon(
                    onPress: () {
                      _businessCardController.isShowMerchantList =
                          !_businessCardController.isShowMerchantList;
                    },
                    icon: _businessCardController.isShowMerchantList
                        ? WBIcons.icon_triangle_pullup_fill
                        : WBIcons.icon_triangle_pulldown_fill,
                    color: mainColor,
                  )
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildInfo(BusinessMerchantsBindClerkList? item) {
    final String position =
        item?.position ?? cardDetail?.position ?? 'dataError'.tr;
    final String company = item?.company ??
        '${'company'.tr}：${cardDetail?.company ?? 'dataError'.tr}';
    return Obx(() {
      Color mainColor = _businessCardColor
          .getMainColor(_cardDetailController.cardDetails.styleId ?? 'blue');
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: Get.context!.wbSize.s12,
          ),
          Row(
            children: [
              SizedBox(
                width: Get.context!.wbSize.s12,
              ),
              Text(
                position,
                style: Get.context!.t15.fw400.copyWith(color: mainColor),
              ),
            ],
          ),
          SizedBox(
            height: Get.context!.wbSize.s4,
          ),
          Row(
            children: [
              SizedBox(
                width: Get.context!.wbSize.s12,
              ),
              Container(
                constraints: const BoxConstraints(maxWidth: 275),
                child: Text(
                  company,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: Get.context!.t12.fw400.copyWith(
                    color: mainColor,
                    height: 1.4,
                  ),
                ),
              ),
              SizedBox(
                width: Get.context!.wbSize.s4,
              ),
              DSImage.asset(
                _businessCardController.getLogo(item?.merchantType),
                width: Get.context!.wbSize.iconSize48,
              ),
              SizedBox(
                width: Get.context!.wbSize.s12,
              ),
            ],
          ),
          SizedBox(
            height: Get.context!.wbSize.s4,
          ),
          _buildAddress(item),
        ],
      );
    });
  }

  Widget _buildAddress(BusinessMerchantsBindClerkList? item) {
    if (cardDetail?.merchantType == '365') {
      return const SizedBox.shrink();
    }
    final String addr =
        item?.addr ?? cardDetail?.merchantAddr ?? cardDetail?.addr ?? '';
    Color buttonBgColor =
        _businessCardColor.getButtonBgColor(cardDetail?.styleId ?? 'blue');
    Color buttonFontColor =
        _businessCardColor.getButtonFontColor(cardDetail?.styleId ?? 'blue');
    Color mainColor = _businessCardColor
        .getMainColor(_cardDetailController.cardDetails.styleId ?? 'blue');
    return Row(
      children: [
        const SizedBox(
          width: 12,
        ),
        SizedBox(
          width: 280,
          child: Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${'address'.tr}：$addr',
                        style: Get.context!.t12.fw400.copyWith(
                          color: mainColor,
                          height: 1.4,
                        ),
                      ),
                      const WidgetSpan(
                          child: SizedBox(
                        width: 8,
                      )),
                      WidgetSpan(
                        style: const TextStyle(
                          height: 1.4,
                        ),
                        child: DSTouchable(
                          onPress: () => {
                            if (item != null)
                              {
                                _businessCardController.navMap({
                                  'name': item.merchantName ?? '',
                                  'lat': item.lat ?? '0',
                                  'lng': item.lng ?? '0',
                                  'address': item.addr ?? '',
                                })
                              }
                            else
                              {
                                _businessCardController
                                    .navRoutes<CardInfoResponseData>(
                                        BusinessCardRouteKeys.navigate)
                              }
                          },
                          child: Container(
                            width: 36,
                            height: 18,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: buttonBgColor,
                              border: Border.all(
                                color: buttonFontColor,
                                width: 0.5,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'navigation'.tr,
                                style: Get.context!.t11.fw400
                                    .copyWith(color: buttonFontColor),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMerchantList(BuildContext context) {
    return Obx(() {
      final _windowsWidth = MediaQuery.of(context).size.width;

      List<Widget> listItem = [];
      for (var element in _cardDetailController.merchantListBindClerk) {
        listItem.add(_bindListItem(element));
      }

      return AnimatedSpreadWidget(
        child: Container(
          width: _windowsWidth,
          margin: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
          child: Container(
            width: 351,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(context.wbSize.radius12),
              ),
              color: _businessCardColor
                  .getRelativeMerchantColor(cardDetail?.styleId ?? 'blue'),
            ),
            child: Column(
              children: listItem,
            ),
          ),
        ),
      );
    });
  }

  Widget _bindListItem(BusinessMerchantsBindClerkList item) {
    if (item.id == cardDetail?.id) {
      return const SizedBox();
    }
    return DSTouchable(
      onPress: () => _businessCardController.switchMerchant(item.id ?? ''),
      child: Column(
        children: [
          _buildDash(),
          _buildInfo(item),
          SizedBox(
            height: Get.context!.wbSize.s16,
          ),
        ],
      ),
    );
  }

  Widget _buildDash() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
      decoration: DashDecoration(
        step: 5,
        span: 10,
        gradient: const SweepGradient(colors: [
          Colors.white,
          Colors.white,
        ]),
      ),
    );
  }
}
