import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///商品状态tag 已发布 - 已下架 - 未发布 - 待审核
///商品管理的自卖列表/代理列表，货源管理的都写在这里
class ListStatusTagBar extends StatelessWidget {
  /// 列表类型:自卖列表 代理列表 货源管理
  late GoodsListType goodsListType;

  ///
  ListStatusTagBar({Key? key, required this.goodsListType}) : super(key: key);

  @override
  Widget build (BuildContext context) {
    /// 控制器
    late GoodsManageController goodsManageController;

    /// 控制器
    late ProductManageController productManageController;

    if (goodsListType == GoodsListType.shelf || goodsListType == GoodsListType.agent) {
      goodsManageController = Get.find<GoodsManageController>();
    }else {
      productManageController = Get.find<ProductManageController>();
    }

    return Obx(() {
      final List<Widget> tempTag = [];
      List<Map<String, String>> currentTagList;
      String currentTagType;
      if (goodsListType == GoodsListType.shelf) {
        currentTagList = goodsManageController.shelfTagList;
        currentTagType = goodsManageController.shelfGoodsType;
      }else if (goodsListType == GoodsListType.agent) {
        currentTagList = goodsManageController.agentTagList;
        currentTagType = goodsManageController.agentGoodsType;
      }else {
        currentTagList = productManageController.productTagList;
        currentTagType = productManageController.productType;
      }

      for (final tag in currentTagList) {
        tempTag.add(DSTouchable(
            onPress: () {
              if (goodsListType == GoodsListType.product) {
                //刷新列表
                productManageController.getProductList(key: tag['key']);
                //刷新分类
                productManageController.getProductTypeList();
              }else {
                //刷新列表
                goodsManageController.getTestGoodsList(key: tag['key']);
                //刷新分类
                goodsManageController.getTypeList(key:tag['key'], goodsListType:goodsListType);
              }
            },
            child: Container(
              alignment: Alignment.center,
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                tag['text'] ?? "",
                style: (currentTagType == tag['key']
                    ? context.t18.fw600.color_27292b(context)
                    : context.t14.color_858c96(context)),
              ),
            )));
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: tempTag,
        ),
      );
    });
  }
}
