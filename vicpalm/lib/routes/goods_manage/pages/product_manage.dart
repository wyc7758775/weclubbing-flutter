import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/product_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_search_bar.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_status_tag_bar.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_type_bar.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_manage_list_item.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/product_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 商品管理
@GetXRouteGetPage(
  name: GoodsManagePageKeys.productMange,
  binding: ProductManageBinding,
  middlewares: [
    MustSignIn,
  ],
)
class ProductManagePage extends GetView<dynamic> {
  /// 控制器
  final _productManageController = Get.find<ProductManageController>();

  /// 控制器
  final _goodsManageController = Get.find<GoodsManageController>();

  ///
  ProductManagePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: DSColors.color_F8,
        appBar: const DSNavBar(title: Text("货源管理",
            style: TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
            ))),
        body: Stack(
          children: [
            Column(
              children: [
                ListSearchBar(goodsListType: GoodsListType.product),
                ListStatusTagBar(goodsListType: GoodsListType.product),
                ListTypeBar(goodsListType: GoodsListType.product),
                Expanded(child: _buildListOfProduct(context)),
                _buildFooter(context),
              ],
            ),
            _buildMainButton(context),
          ],
        )
      ),
    );
  }

  /// 货源列表
  Widget _buildListOfProduct(BuildContext context) {
    return SizeCacheWidget(
        child: DSList<ProductManageReponseList>.list(
          listController: _productManageController.productListContoller,
          frameRendering: false,
          cacheable: false,
          requestNetworkData: (int index) =>
              _productManageController.getStoreProductList(index),
          itemBuilder: (item, index) => FrameSeparateWidget(
            index: index,
            placeHolder: Container(
              decoration: BoxDecoration(
                  color: DSColors.lightBlue50,
                  borderRadius: BorderRadius.circular(16)),
              height: 226,
            ),
            child: GoodsManageItem(productItem: item, type: GoodsItemType.product),
          ),
        ));
  }

  /// 尾巴高度
  Widget _buildFooter(BuildContext context) {
    return Container(
      height: 50,
    );
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton(BuildContext context) {
    //下边导航高度
    final double safeBottom = MediaQuery.of(context).padding.bottom;

    return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: DSColors.black12, blurRadius: 20.0)],
          ),
          padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + safeBottom),
          child: DSButton(
            size: DSButtonSize.large,
            text: "新建货源",
            type: DSButtonType.primary,
            onPress: () {
              late DSOverlayFutureFunc cancel;
              cancel = DSActionSheet.show(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DSGrid(
                      columnNum: 2,
                      children: [
                        DSGridItem(
                          text: "实体货源",
                          iconWidget: DSImage.asset(
                              "assets/images/goods_manage/product_e.png",
                              width: context.wbSize.s24,
                              height: context.wbSize.s24),
                          onPress: () {
                            cancel();
                            _goodsManageController.navRouters('新增实体货源');
                          },
                        ),
                        DSGridItem(
                          text: "虚拟货源",
                          iconWidget: DSImage.asset(
                              "assets/images/goods_manage/product_v.png",
                              width: Get.context!.wbSize.s24,
                              height: Get.context!.wbSize.s24),
                          onPress: () {
                            cancel();
                            _goodsManageController.navRouters('新增虚拟货源');
                          },
                        )
                      ],
                    ),
                  ],
                ),
                cancelText: '取消',
              );
            },
          ),
        ));
  }
}
