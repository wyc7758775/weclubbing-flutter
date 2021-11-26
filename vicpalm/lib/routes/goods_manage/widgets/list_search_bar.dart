import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///搜索栏(商品管理的自卖列表/代理列表，货源管理的搜索栏都写在这里)
class ListSearchBar extends StatelessWidget {
  /// 列表类型:
  late GoodsListType goodsListType;
  ///
  ListSearchBar({Key? key, required this.goodsListType}) : super(key: key);

  @override
  Widget build (BuildContext context) {
    /// 控制器
    late GoodsManageController goodsManageController;

    /// 控制器
    late ProductManageController productManageController;

    String keyWordValue = "";
    if (goodsListType == GoodsListType.shelf) {
      goodsManageController = Get.find<GoodsManageController>();
      keyWordValue = goodsManageController.selfKeyword;
    }else if (goodsListType == GoodsListType.agent) {
      goodsManageController = Get.find<GoodsManageController>();
      keyWordValue = goodsManageController.agentKeyword;
    }else {
      productManageController = Get.find<ProductManageController>();
      keyWordValue = productManageController.keyword;
    }
    return DSSearchTheme(
      data: DSSearchThemeData(
        backgroundColor: DSColors.color_EE,
        color: Colors.transparent,
      ),
      child: DSSearch(
        placeholder: "请输入搜索关键字...",
        value: keyWordValue,
        showClear: true,
        onChange: (value) {
          if (goodsListType == GoodsListType.shelf) {
            goodsManageController.selfKeyword = value;
          }else if (goodsListType == GoodsListType.agent) {
            goodsManageController.agentKeyword = value;
          }else {
            productManageController.keyword = value;
          }
        },
        actions: [
          Obx(() {
            String value = "";
            if (goodsListType == GoodsListType.shelf) {
              value = goodsManageController.selfKeyword;
            }else if (goodsListType == GoodsListType.agent) {
              value = goodsManageController.agentKeyword;
            }else {
              value = productManageController.keyword;
            }
            return DSTouchable(
                onPress: () {
                  if (goodsListType == GoodsListType.shelf) {
                    goodsManageController.getTestGoodsList(key: goodsManageController.shelfGoodsType);
                  }else if (goodsListType == GoodsListType.agent) {
                    goodsManageController.getTestGoodsList(key: goodsManageController.agentGoodsType);
                  }else {
                    productManageController.getProductList(key: productManageController.productType);
                  }
                },
                child: SizedBox(
                  width: 50,
                  child: Center(
                    child: Text(
                      value.isEmpty ? "取消" : "搜索",
                      style: TextStyle(color: DSColors.black9),
                    ),
                  ),
                ));
          })
        ],
        showIcon: true,
      ),
    );
  }
}
