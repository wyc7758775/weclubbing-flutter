import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/commons/utils.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

/// 会员卡详情
@GetXRouteGetPage(
    name: MemberCardManagerKeys.memberCardDetailsManager,
    binding: MemberCardDetailsPageBinding)
class MemberCardDetailsPage extends GetView<MemberCardDetailsController> {
  /// 构造
  const MemberCardDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: context.color_white,
      body: DSLoader.withRefresher(
        request: controller.getMemberCardDetails,
        onRefresh: controller.refreshMemberCardDetails,
        withRefresherBuilder: (BuildContext context, ScrollPhysics physics,
            Widget? header, Widget? footer) {
          final _memberCardDetails = controller.memberCardDetails;
          final _hasCoverImg = _memberCardDetails.coverImg != null &&
              _memberCardDetails.coverImg!.isNotEmpty;
          final _hasStoreCode = _memberCardDetails.storeCode != null &&
              _memberCardDetails.storeCode!.isNotEmpty;
          final _textColor =
              getTextColorByRemarks(context, _memberCardDetails.remarks);
          const _coverImgHeight = 300.0;
          const _headerHeight = 170.0;
          const _headerPadding = 12.0;
          const _headerTop = 100.0;
          return CustomScrollView(
            physics: physics,
            slivers: [
              if (header != null) header,
              DSSliverNavBar(
                titleText: '会员卡详情',
                showSafeArea: true,
                toolbarInactiveIconColor: _textColor,
                toolbarActiveIconColor: context.color_black,
                toolbarInactiveTextColor: _textColor,
                toolbarActiveTextColor: context.color_black,
                background: Stack(
                  children: [
                    Container(
                      width: size.width,
                      height: _coverImgHeight,
                      color: context.color_primary,
                      child: _hasCoverImg
                          ? DSImage.network(
                              _memberCardDetails.coverImg!,
                              fit: BoxFit.fill,
                            )
                          : const SizedBox.shrink(),
                    ),
                    Positioned(
                      top: _headerTop,
                      left: _headerPadding,
                      child: Container(
                        width: size.width - _headerPadding * 2,
                        height: _headerHeight,
                        padding: const EdgeInsets.only(
                          top: _headerPadding,
                          left: _headerPadding,
                          right: _headerPadding,
                          bottom: _headerPadding * 2,
                        ),
                        child: _headerBuilder(),
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.only(top: 24),
                  child: DSCellGroup(
                    children: [
                      DSCell(
                        title: '我的券',
                        arrowDirection: DSCellArrowDirection.right,
                        value: _memberCardDetails.couponCount != null &&
                                _memberCardDetails.couponCount! > 0
                            ? _memberCardDetails.couponCount!.toString()
                            : null,
                        onPress: () {
                          if (_hasStoreCode) {
                            Get.toNamed<void>(
                                MemberCardManagerKeys.ticketListPage);
                          }
                        },
                      ),
                      DSCell(
                        title: '立即充值',
                        arrowDirection: DSCellArrowDirection.right,
                        onPress: () {
                          Get.toNamed<void>(MemberCardManagerKeys.rechargePage);
                        },
                      ),
                      DSCell(
                        title: '商家首页',
                        arrowDirection: DSCellArrowDirection.right,
                        onPress: () {
                          if (_hasStoreCode) {
                            Get.toNamed<void>(
                              CompanyPageKeys.companyDetailsPage,
                              arguments: _memberCardDetails.storeCode,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _headerBuilder() {
    return Builder(
      builder: (context) {
        final _memberCardDetails = controller.memberCardDetails;
        final _hasHeadImg = _memberCardDetails.headImg != null &&
            _memberCardDetails.headImg!.isNotEmpty;

        final _textColor =
            getTextColorByRemarks(context, _memberCardDetails.remarks);

        final _titleTextStyle = context.t13.copyWith(color: _textColor);
        final _descTextStyle = context.t11.copyWith(color: _textColor);

        final _growthValue = _memberCardDetails.growthValue;
        final _vipLevelInfo = _memberCardDetails.vipLevelInfo;
        final _nextVipLevelInfo = _memberCardDetails.nextVipLevelInfo;

        const _progressBarWidth = 150.0;
        final _progressWidth = min<double>(
              1.0,
              (_growthValue ?? 0) / (_vipLevelInfo?.finalVal ?? 1),
            ) *
            _progressBarWidth;

        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 48,
              child: Row(
                children: [
                  if (_hasHeadImg)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: DSImage.network(
                          _memberCardDetails.headImg!,
                          width: 48,
                          height: 48,
                        ),
                      ),
                    ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _memberCardDetails.name ?? '',
                              maxLines: 1,
                              style: _titleTextStyle,
                            ),
                            Container(
                              alignment: Alignment.centerLeft,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              margin: const EdgeInsets.only(left: 2),
                              decoration: BoxDecoration(
                                color: _textColor.withAlpha(30),
                                borderRadius: BorderRadius.circular(2),
                              ),
                              child: Text(
                                'vip${_vipLevelInfo?.serialNum ?? 0}',
                                style: context.t11
                                    .copyWith(color: context.color_primary),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: _progressBarWidth,
                          height: 2,
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: _textColor.withAlpha(30),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: Container(
                            width: _progressWidth,
                            height: 2,
                            color: _textColor,
                          ),
                        ),
                        if (_nextVipLevelInfo != null &&
                            _nextVipLevelInfo.serialNum != null &&
                            _nextVipLevelInfo.initVal != null &&
                            _growthValue != null)
                          Row(
                            children: [
                              Text(
                                '升级VIP${_nextVipLevelInfo.serialNum ?? ''}还需',
                                style: _descTextStyle,
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  color: _textColor.withAlpha(30),
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  alignment: Alignment.center,
                                  child: Text(
                                    (_nextVipLevelInfo.initVal! - _growthValue)
                                        .toString(),
                                    style: _descTextStyle,
                                  ),
                                ),
                              ),
                              Text("成长值", style: _descTextStyle),
                            ],
                          )
                        else if (_memberCardDetails.tips != null)
                          Text(
                            _memberCardDetails.tips!,
                            style: _descTextStyle,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                DSTouchable(
                  onPress: () {
                    toInfo("积分查询");
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${_memberCardDetails.integral ?? 0}',
                        style: _titleTextStyle,
                      ),
                      const SizedBox(height: 8),
                      Text('积分', style: _titleTextStyle),
                    ],
                  ),
                ),
                Container(
                  color: _textColor.withAlpha(30),
                  width: 1,
                  height: 30,
                ),
                DSTouchable(
                  onPress: () {
                    toInfo("成长值记录");
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${_growthValue ?? 0}',
                        style: _titleTextStyle,
                      ),
                      const SizedBox(height: 8),
                      Text('成长值', style: _titleTextStyle),
                    ],
                  ),
                ),
                Container(
                  color: _textColor.withAlpha(30),
                  width: 1,
                  height: 30,
                ),
                DSTouchable(
                  onPress: () {
                    toInfo("预充值记录");
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${_memberCardDetails.balanceYuan ?? 0}',
                        style: _titleTextStyle,
                      ),
                      const SizedBox(height: 8),
                      Text('预充值', style: _titleTextStyle),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  ///  去会员积分详情、成长值、预充值页
  void toInfo(String title) {
    Get.toNamed<dynamic>(MemberCardManagerKeys.merchantCardDetailsInfo,
        parameters: {"title": title});
  }
}
