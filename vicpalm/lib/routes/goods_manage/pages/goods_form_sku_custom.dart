import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 自定义sku
/// /// 商品编辑生成表单
@GetXRouteGetPage(
    name: GoodsManagePageKeys.shelfGoodsManage, binding: GoodsManageBinding)
class GoodsFormSkuCustom extends StatefulWidget {
  @override
  _GoodsFormSkuCustomState createState() => _GoodsFormSkuCustomState();
}

class _GoodsFormSkuCustomState extends State<GoodsFormSkuCustom> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: BackButton(
            color: DSColors.color_27292B,
          ),
          title: const DSText(data: '自定义sku', type: DSTextType.title1),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              DSActionSheetTheme.merge(
                  data: const DSActionSheetThemeData(
                      actionSheetMaxHeightRatio: 1,
                      actionSheetTitleHeight: 80,
                      actionSheetBackgroundColor: Colors.red),
                  child: DSActionSheet(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const DSText(data: '自定义面板'),
                        SizedBox(
                          height: 297,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  width: 200,
                                  height: 100,
                                  color: Colors.red,
                                ),
                                Container(
                                  width: 200,
                                  height: 220,
                                  color: Colors.yellow,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    titleText: '提示文本、解释文本、警示文本',
                    cancelText: '取消',
                  )),
              DSButton(
                text: '选择sku',
                onPress: () {
                  late DSOverlayFutureFunc cancel;
                  cancel = DSActionSheet.show(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const DSText(data: '自定义面板'),
                        SizedBox(
                          height: 297,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  width: 200,
                                  height: 100,
                                  color: Colors.red,
                                ),
                                Container(
                                  width: 200,
                                  height: 220,
                                  color: Colors.yellow,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    titleText: '提示文本、解释文本、警示文本',
                    cancelText: '取消',
                  );
                },
              )
            ],
          ),
        ));
  }

  /// 添加prototype按钮
  /// 批量添加按钮

  /// 选择商品规格
  Widget _buildSkuType(BuildContext context) {
    return Container();
  }
}
