import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/self_team/self_team_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_product_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_sell_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

///
class SelfTeamPageProps {
  ///
  SelfTeamPageProps({
    required this.storeCode,
    required this.userCode,
    required this.merchantName,
  });

  ///
  final String storeCode;

  ///
  final String userCode;

  ///
  final String merchantName;
}

@GetXRouteGetPage(
  name: CardPageKeys.selfTeam,
  binding: SelfTeamBindings,
)

///
class SelfTeamPage extends StatefulWidget {
  ///
  const SelfTeamPage({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  _SelfTeamPageState createState() => _SelfTeamPageState();
}

class _SelfTeamPageState extends State<SelfTeamPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  ///
  final _selfTeamController = Get.put(SelfTeamController());

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  ///
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return PageWidget(
      backgroundColor: context.color_f8f8f8,
      titleLabel: 'my_team'.tr,
      action: [
        DSTouchable(
          onPress: _selfTeamController.handleAction,
          child: Icon(
            WBIcons.icon_circle_other_features_outline,
            color: context.color_27292b,
            size: context.wbSize.iconSize24,
          ),
        ),
      ],
      body: _buildContainer(context),
    );
  }

  Widget _buildContainer(
    BuildContext context,
  ) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMerchantInfo(),
          SizedBox(
            height: context.wbSize.s12,
          ),
          _buildSumSellCount(),
          SizedBox(
            height: context.wbSize.s12,
          ),
          _buildPerformance(),
          _buildTabBar(),
          _buildBody(context),
          SizedBox(
            height: MediaQuery.of(context).padding.bottom,
          ),
        ],
      ),
    );
  }

  Widget _buildMerchantInfo() {
    return Column(
      children: [
        SizedBox(
          height: context.wbSize.s12,
        ),
        BusinessCardBox(
            child: Column(
          children: [
            _buildMerchantInfoProfile(),
            SizedBox(
              height: context.wbSize.s12,
            ),
            const DSDivider(),
            SizedBox(
              height: context.wbSize.s12,
            ),
            _buildMerchantInfoFunction(),
          ],
        )),
      ],
    );
  }

  Widget _buildMerchantInfoProfile() {
    return Obx(
      () => Row(
        children: [
          AvatarPreview(
            src: _selfTeamController.headImage,
            isPreview: true,
          ),
          SizedBox(
            width: context.wbSize.s12,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _selfTeamController.userName,
                    style: context.t13.fw400.color_27292b(context),
                  ),
                  SizedBox(
                    width: context.wbSize.s8,
                  ),
                  Text(
                    _selfTeamController.roleText,
                    style: context.t13.fw400.color_858c96(context),
                  ),
                ],
              ),
              SizedBox(
                height: context.wbSize.s8,
              ),
              Text(
                _selfTeamController.merchantName,
                style: context.t13.fw400.color_27292b(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMerchantInfoFunction() {
    return Obx(() {
      if (_selfTeamController.role == 1) {
        return _buildRole1Function();
      } else {
        return _buildRole20Function();
      }
    });
  }

  Widget _buildRole20Function() {
    final fontStyles = context.t13.fw400.color_27292b(context);
    return DSTouchable(
      onPress: () {
        _businessCardController.navRoutes<String>(
          BusinessCardRouteKeys.merchantIndex,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                WBIcons.icon_member_outline,
                color: context.color_2e6dff,
                size: context.wbSize.iconSize16,
              ),
              SizedBox(
                width: context.wbSize.s4,
              ),
              Text(
                'business_index'.tr,
                style: fontStyles,
              ),
            ],
          ),
          Row(
            verticalDirection: VerticalDirection.up,
            children: [
              Row(
                children: [
                  Text(
                    'go'.tr,
                    style: fontStyles,
                  ),
                  Text(
                    'business_index'.tr,
                    style: fontStyles,
                  ),
                ],
              ),
              SizedBox(
                width: context.wbSize.s4,
              ),
              Icon(
                WBIcons.icon_forward_fill,
                color: context.color_27292b,
                size: context.wbSize.iconSize12,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRole1Function() {
    final fontStyles = context.t13.fw400.color_27292b(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              WBIcons.icon_collectors_fill,
              color: context.color_2e6dff,
              size: context.wbSize.iconSize16,
            ),
            SizedBox(
              width: context.wbSize.s8,
            ),
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(
                    BusinessTeamManagerPageKeys.businessTeamManagerSearchMore);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '旗下精英',
                    style: context.t13.fw500.color_27292b(context),
                  ),
                  SizedBox(
                    height: context.wbSize.s4,
                  ),
                  Obx(
                    () => Text(
                      '${_selfTeamController.partnersCount} 人',
                      style: fontStyles,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        DSTouchable(
          child: Row(
            children: [
              Icon(
                WBIcons.icon_enterprise_fill,
                color: context.color_2e6dff,
                size: context.wbSize.iconSize16,
              ),
              SizedBox(
                width: context.wbSize.s8,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'business_index'.tr,
                    style: context.t13.fw500.color_27292b(context),
                  ),
                  SizedBox(
                    height: context.wbSize.s4,
                  ),
                  Row(
                    children: [
                      Text(
                        'go'.tr,
                        style: fontStyles,
                      ),
                      Text(
                        'business_index'.tr,
                        style: fontStyles,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          onPress: () {
            _businessCardController.navRoutes<String>(
              BusinessCardRouteKeys.merchantIndex,
            );
          },
        ),
      ],
    );
  }

  Widget _buildSumSellCount() {
    return Obx(() {
      List<Map<String, String>> sellCounts = [
        {
          'name': '累计销售额(元)',
          'value': _selfTeamController.totalNumber['orderAmount'] ?? '0',
        },
        {
          'name': '累计销售(单)',
          'value': _selfTeamController.totalNumber['brokerage'] ?? '0',
        },
        {
          'name': '提成(元)',
          'value': _selfTeamController.totalNumber['orderCount'] ?? '0',
        }
      ];

      List<Widget> rows = <Widget>[];
      for (var i in sellCounts) {
        rows.add(_buildColumn(
          i['name'].toString(),
          i['value'].toString(),
        ));
      }

      return BusinessCardBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: rows,
        ),
        color: context.color_primary,
      );
    });
  }

  Widget _buildColumn(String name, String value) {
    return Column(
      children: [
        Text(
          value,
          style: context.t18.fw500.color_white(context),
        ),
        SizedBox(
          height: context.wbSize.s8,
        ),
        Text(
          name,
          style: context.t13.fw400.color_white(context),
        ),
      ],
    );
  }

  Widget _buildPerformance() {
    return Obx(
      () => BusinessCardBox(
        child: Column(
          children: [
            _buildPerformanceColumn(
              '我的业绩',
              _selfTeamController.selfData,
            ),
            SizedBox(
              height: context.wbSize.s12,
            ),
            _buildPerformanceColumn(
              '我的合伙人',
              _selfTeamController.subData,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceColumn(String name, dynamic valueObj) {
    String orderAmount =
        Util.getPriceInFen2yuan((valueObj?.orderAmount ?? 0).toString());
    String orderCount = (valueObj?.orderCount ?? 0).toString();
    String brokerage =
        Util.getPriceInFen2yuan((valueObj?.brokerage ?? 0).toString());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.wbSize.s12,
            vertical: context.wbSize.s4,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.wbSize.radius12),
            color: context.color_black,
          ),
          child: Text(
            name,
            style: context.t13.fw400.color_white(context),
          ),
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildPerformanceColumnRowItem(
              '累计销售额(元)',
              orderAmount,
            ),
            _buildPerformanceColumnRowItem(
              '销售订单(单)',
              orderCount,
            ),
            _buildPerformanceColumnRowItem(
              '提成(元)',
              brokerage,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPerformanceColumnRowItem(String name, String value) {
    return Column(
      children: [
        Text(
          name,
          style: context.t13.fw400.color_858c96(context),
        ),
        SizedBox(
          height: context.wbSize.s4,
        ),
        Text(
          value,
          style: context.t16.fw500.color_27292b(context),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: context.color_f8f8f8,
          child: Column(
            children: [
              SizedBox(
                height: context.wbSize.s12,
              ),
              Row(
                children: [
                  SizedBox(
                    width: context.wbSize.s12,
                  ),
                  Text(
                    'TA的销售列表',
                    style: context.t16.fw500.color_27292b(context),
                  ),
                ],
              ),
              SizedBox(
                height: context.wbSize.s12,
              ),
            ],
          ),
        ),
        Container(
          color: context.color_f8f8f8,
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: context.wbSize.s12,
            ),
            decoration: BoxDecoration(
              color: context.color_white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(
                  context.wbSize.radius12,
                ),
              ),
            ),
            child: DSTabBar(
              key: _selfTeamController.keyByMenusInSelfTeam,
              labelPadding: EdgeInsets.zero,
              controller: _tabController,
              tabs: [
                DSTabBarTab(
                  text: 'relate_product'.tr,
                ),
                DSTabBarTab(
                  text: 'sell_count'.tr,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// todo： 这里的高度偷懒， 没有研究如何让它自适应，以后有机会再改吧，累了
  Widget _buildBody(BuildContext context) {
    return Container(
      height: 120 * 3 + 44 + context.wbSize.s12 + 46,
      margin: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(context.wbSize.radius12),
        ),
        color: context.color_white,
      ),
      child: DSTabBarView(
        controller: _tabController,
        children: [
          Column(
            children: [
              SizedBox(
                height: context.wbSize.s12,
              ),
              _buildBodyProducts(),
              _buildGetMore(0),
            ],
          ),
          Column(
            children: [
              SizedBox(
                height: context.wbSize.s12,
              ),
              _buildBodySells(),
              _buildGetMore(1),
            ],
          )
        ],
      ),
    );
  }

  /// 商品列表
  /// 6是因为这里只需要展示6个参数，不到留就填上，补全6个，是因为这样写简单一些
  Widget _buildBodyProducts() {
    return SizedBox(
      width: double.infinity,
      height: 360 + 46,
      child: DSLoader(
        request: () async {
          if (_selfTeamController.products.isNotEmpty) {
            return const DSLoaderEvent.done();
          }

          await _selfTeamController.getProduct();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) => Obx(
          () {
            final tempArray = <Widget>[];
            for (var element in _selfTeamController.products) {
              tempArray.add(
                SelfTeamProduct(
                  item: element,
                ),
              );
            }
            if (tempArray.isEmpty) {
              return const SizedBox(
                height: 360,
                child: DSLoaderWidget.empty(),
              );
            }
            if (tempArray.isNotEmpty && 6 - tempArray.length > 0) {
              for (var i = 0; i < (6 - tempArray.length + 1); i++) {
                tempArray.add(
                  const Expanded(
                    child: SizedBox(
                      width: 100,
                    ),
                  ),
                );
              }
            }

            return Wrap(
              runSpacing: context.wbSize.s12,
              alignment: WrapAlignment.spaceEvenly,
              children: tempArray,
            );
          },
        ),
      ),
    );
  }

  Widget _buildBodySells() {
    return SizedBox(
      width: double.infinity,
      height: 360 + 46,
      child: DSLoader(
        request: () async {
          if (_selfTeamController.sells.isNotEmpty) {
            return const DSLoaderEvent.done();
          }
          await _selfTeamController.getSell();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) => Obx(
          () {
            if (_selfTeamController.sells.isEmpty) {
              return const SizedBox(
                height: 360,
                child: DSLoaderWidget.empty(),
              );
            }

            final tempArray = <Widget>[_buildSellTitle()];

            for (var element in _selfTeamController.sells) {
              tempArray.add(SelfTeamSellItem(
                item: element,
              ));
            }

            return Column(
              children: tempArray,
            );
          },
        ),
      ),
    );
  }

  Widget _buildSellTitle() {
    final fontStyle = context.t13.fw400.color_27292b(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 160 + context.wbSize.s4,
            child: Text(
              '商品名称',
              style: fontStyle,
            ),
          ),
          SizedBox(
            width: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '价格',
                  style: fontStyle,
                ),
                Text(
                  '数量',
                  style: fontStyle,
                ),
                Text(
                  '提成',
                  style: fontStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGetMore(int index) {
    return DSTouchable(
      onPress: () => _selfTeamController.navMoreList(index),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(context.wbSize.radius12),
          ),
          color: context.color_white,
        ),
        child: Center(
          child: Text(
            '查看更多',
            style: context.t13.fw400.color_27292b(context),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
