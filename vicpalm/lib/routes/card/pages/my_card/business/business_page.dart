import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_background_colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/card_icon_show.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/card/business_card_product.dart';
import 'package:com_weclubbing_vicpalm/widgets/extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'card/business_card_copartner.dart';
import 'card/business_card_cover.dart';
import 'card/business_card_functions.dart';
import 'card/business_card_live.dart';
import 'card/business_card_news.dart';
import 'card/business_card_sign.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/30 15:12
/// 说明: 商务名片
@GetXRouteGetPage(
  name: CardPageKeys.business,
  binding: AllDetailsBinding,
)
class BusinessPage extends StatefulWidget {
  /// item 数据项
  final CardInfoResponseData? item;

  /// 显示模块
  final CardIconShow? show;

  /// 页面类型
  final CardJumpType type;

  /// 编辑回调
  final Function? editCallBack;

  /// 删除回调
  final Function? delCallBack;

  /// 打电话回调
  final Function? callUpCallBack;

  /// 分享回调
  final Function? shareCallBack;

  /// 企业回调
  final Function? companyCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  ///
  const BusinessPage({
    this.item,
    this.show,
    this.type = CardJumpType.card,
    this.editCallBack,
    this.delCallBack,
    this.callUpCallBack,
    this.shareCallBack,
    this.companyCallBack,
    this.clerkMallCallBack,
    Key? key,
  }) : super(key: key);

  @override
  _BusinessPageState createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 商务名片 控制器
  final _businessCardController = Get.put(BusinessCardController());

  ///
  final _chooseCardTemplateController =
      Get.find<ChooseCardTemplateController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 标题栏
  late AppBar appBar;

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _askPermissions(null);
  }

  Future<void> _askPermissions(String? routeName) async {
    PermissionStatus permissionStatus = await _getContactPermission();
    if (permissionStatus == PermissionStatus.granted) {
      if (routeName != null) {
        Navigator.of(context).pushNamed(routeName);
      }
    } else {
      _handleInvalidPermissions(permissionStatus);
    }
  }

  Future<PermissionStatus> _getContactPermission() async {
    PermissionStatus permission = await Permission.contacts.status;
    if (permission != PermissionStatus.granted &&
        permission != PermissionStatus.permanentlyDenied) {
      PermissionStatus permissionStatus = await Permission.contacts.request();
      return permissionStatus;
    } else {
      return permission;
    }
  }

  void _handleInvalidPermissions(PermissionStatus permissionStatus) {
    if (permissionStatus == PermissionStatus.denied) {
      const snackBar = SnackBar(content: Text('Access to contact data denied'));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
      const snackBar =
          SnackBar(content: Text('Contact data not available on device'));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  /// 弹出窗口
  /// todo: 功能完成再加入透明度渐变的简单算法
  Widget buildDsPopoverButtonView(double shrinkOffset) {
    return DSButtonTheme.merge(
      data: const DSButtonThemeData(
        normalTypeBackgroundColor: Colors.transparent,
        normalTypeHighlightColor: Colors.transparent,
      ),
      child: DSPopoverButton(
        popoverBoxShadow: const [
          BoxShadow(
            color: Colors.black,
            blurRadius: 5.0,
          )
        ],
        popoverBuilder: (context) {
          return DSPopoverActions(
            children: <Widget>[
              DSPopoverAction(
                icon: Icons.qr_code,
                text: 'qr_code'.tr,
                onPress: () {
                  _businessCardController.navRoutes<dynamic>(
                    BusinessCardRouteKeys.clerkQr,
                  );
                },
              ),
              DSPopoverAction(
                icon: Icons.delete_outline,
                text: 'delete_clerk'.tr,
                onPress: () {
                  if (widget.delCallBack != null) {
                    widget.delCallBack!();
                  }
                },
              ),
            ],
          );
        },
        child: Icon(
          Icons.menu,
          color: shrinkOffset > 10 ? Colors.black : DSColors.white,
        ),
      ),
    );
  }

  /// 编辑和保存按钮
  Widget editAndSaveView(BuildContext context) {
    if (widget.type == CardJumpType.edit) return const SizedBox.shrink();

    return Positioned(
        bottom: MediaQuery.of(context).padding.bottom,
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingMd,
          ),
          child: Row(
            children: [
              DSTouchable(
                onPress: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 45,
                  padding: EdgeInsets.symmetric(
                    horizontal: DSCommonStyles.spcingLg,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius:
                        BorderRadius.circular(DSCommonStyles.borderLg),
                  ),
                  child: Text(
                    "back_edit".tr,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: DSCommonStyles.spcingLg,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    final versionIndex =
                        _chooseCardTemplateController.versionIndex.value;
                    if (versionIndex == 0) {
                      Get.put(EditCardController()).handleData().then((value) {
                        if (value) {
                          Get.back<dynamic>();
                          Get.back<dynamic>();
                          Get.back<dynamic>(result: "refresh");
                        }
                      });
                    } else if (versionIndex == 1) {
                      Get.put(EditCardController()).handleData().then((value) {
                        if (value) {
                          Get.back<dynamic>();
                          Get.back<dynamic>(result: "refresh");
                        }
                      });
                    }
                  },
                  child: Container(
                    height: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: DSColors.primaryColor,
                      borderRadius:
                          BorderRadius.circular(DSCommonStyles.borderLg),
                    ),
                    child: Text(
                      "save".tr,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return DSRefresher.builder(
      scrollController: _cardDetailController.scrollController,
      builder: _buildContainer,
    );
  }

  Widget _buildContainer(
    BuildContext context,
    ScrollPhysics physics,
    Widget? header,
    Widget? footer,
  ) {
    return ExtendedNestedScrollViewWithBounce(
      pinnedHeaderSliverHeightBuilder: () =>
          MediaQuery.of(context).padding.top + 44 + 36,
      headerSliverBuilder: _headerSliverBuilder,
      body: _buildBody(context),
    );
  }

  List<Widget> _headerSliverBuilder(
      BuildContext context, bool innerBoxIsScrolled) {
    return <Widget>[
      _buildTitleBar(context),
      SliverPinnedToBoxAdapter(
        child: Obx(() {
          if (_cardDetailController.isLoadingInMenu) {
            return const SizedBox.shrink();
          }
          return _buildTabBar();
        }),
      ),
    ];
  }

  Widget _buildTitleBar(BuildContext context) {
    return Obx(() => DSSliverNavBar(
          transparencyFactor: 2,
          showSafeArea: true,
          toolbarInactiveTextColor: Colors.white,
          toolbarActiveTextColor: Colors.black87,
          toolbarInactiveIconColor: Colors.white,
          toolbarActiveIconColor: Colors.black87,
          titleText: _cardDetailController.cardDetails.merchantName.toString(),
          actionsBuilder: (
            BuildContext context,
            double shrinkOffset,
            double? minExtent,
            double maxExtent,
            bool overlapsContent,
            double ratio,
          ) {
            return [buildDsPopoverButtonView(shrinkOffset)];
          },
          background: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  _buildBackgroundImageBar(context),
                  _buildCardCover(context)
                ],
              ),
              BusinessCardFunctions(
                editCallBack: widget.editCallBack,
              ),
              // const BusinessCardStatistics(),
              BusinessCardSign(),
              // const BusinessCardMap(),
              BusinessCardCopartner(),
              BusinessCardLive(),
            ],
          ),
        ));
  }

  Widget _buildBackgroundImageBar(BuildContext context) {
    return Obx(() => SizedBox(
          width: MediaQuery.of(context).size.width,
          child: _cardDetailController.cardDetails.bgskinUrl == null
              ? Container(
                  width: MediaQuery.of(context).size.width,
                  height: 250,
                  decoration: BoxDecoration(
                    // borderRadius: BorderRadius.circular(12),
                    borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(32)),
                    color: BusinessCardBgColor.blue,
                  ),
                )
              : DSImage.network(
                  _cardDetailController.cardDetails.bgskinUrl ?? '',
                  height: 250,
                  fit: BoxFit.cover,
                ),
        ));
  }

  Widget _buildCardCover(BuildContext context) {
    return BusinessCardCover(
      cardDetail: _cardDetailController.cardDetails,
    );
  }

  Widget _buildTabBar() {
    return Obx(() => Container(
        color: Colors.white,
        child: DSTabBar(
            key: _cardDetailController.keyByMenu,
            controller: _tabController,
            labelPadding: EdgeInsets.zero,
            indicator: DSTabBarBoxIndicator(
              margin: const EdgeInsets.only(bottom: 4),
              borderSide: const BorderSide(width: 5.0),
              size: 25,
              boxShadow: [
                BoxShadow(
                  color: DSColors.color_7EA4FC.withOpacity(0.6),
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
              gradient: LinearGradient(
                colors: [
                  DSColors.color_5ABDFF,
                  DSColors.color_5ABDFF.withOpacity(0.4),
                ],
              ),
            ),
            tabs: _cardDetailController.menuSort == '0'
                ? [
                    DSTabBarTab(text: _cardDetailController.productName),
                    DSTabBarTab(text: _cardDetailController.newName),
                  ]
                : [
                    DSTabBarTab(text: _cardDetailController.newName),
                    DSTabBarTab(text: _cardDetailController.productName),
                  ])));
  }

  Widget _buildBody(BuildContext context) {
    return DSLoader(
        request: () async {
          await _cardDetailController.getMenuNames();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) => _buildTabList(context));
  }

  Widget _buildTabList(BuildContext context) {
    return Obx(() {
      return DSTabBarView(
          controller: _tabController,
          children: _cardDetailController.menuSort == '0'
              ? [
                  const BusinessCardProduct(),
                  const BusinessCardNews(),
                ]
              : [
                  const BusinessCardNews(),
                  const BusinessCardProduct(),
                ]);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }
}
