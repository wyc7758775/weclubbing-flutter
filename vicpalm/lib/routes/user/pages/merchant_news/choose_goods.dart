import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///  wzj 2021/9/17 16:52
///  发布动态下商品选择页
@GetXRouteGetPage(
    name: UserPageKeys.chooseGoodsPage, binding: MerchantNewsBinding)
class ChooseGoodsPage extends GetView<MerchantNewsController> {
  ///  构造
  const ChooseGoodsPage({Key? key}) : super(key: key);

  TextStyle get _titleStyle =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
  TextStyle get _moneyStyle =>
      TextStyle(fontSize: 14, color: DSColors.color_FF6300);
  TextStyle get _youStyle => TextStyle(fontSize: 12, color: DSColors.white);
  TextStyle get _tagStyle => TextStyle(
      fontSize: 12,
      color: DSColors.color_FF6300,
      backgroundColor: DSColors.white);
  TextStyle get _peopleStyle => TextStyle(fontSize: 12, color: DSColors.black9);

  @override
  Widget build(BuildContext context) {
    //初始化商品列表
    controller.getGoodsList();
    // TODO: implement build
    return PageWidget(
      titleLabel: '选择附带商品',
      action: [
        DSTouchable(
            child: DSText(
          data: '确定',
          style: TextStyle(color: DSColors.blue),
        ))
      ],
      body: Obx(() {
        return DSGrid(
          columnNum: 2,
          children: controller.goodsList
              .map((e) => goodsItem(GoodsManageReponseList(),
                  width: MediaQuery.of(context).size.width / 2 - 20))
              .toList(),
        );
      }),
    );
  }

  ///  wzj 2021/9/17 17:37
  ///  商品item
  Widget goodsItem(GoodsManageReponseList data, {double? width = 200}) {
    return Container(
      width: width,
      height: width! * 1.6,
      margin: const EdgeInsets.fromLTRB(12, 12, 0, 0),
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          color: DSColors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            child: Image.asset(
              "assets/images/bg.png",
              fit: BoxFit.fill,
              width: width,
              height: width,
            ),
          ),
          const SizedBox(height: 2),
          DSText(data: '  达到撒多', style: _titleStyle),
          const SizedBox(height: 2),
          DSText(data: '  ￥123', style: _moneyStyle),
          const SizedBox(height: 5),
          Row(
            children: [_baoYouTag(data: '物流商品'), _myTag(data: '原价')],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              const SizedBox(width: 5),
              const DSIcon(icon: DSIcons.phone, size: 10),
              const SizedBox(width: 5),
              DSText(data: '4', style: _peopleStyle),
            ],
          ),
        ],
      ),
    );
  }

  ///  标签
  Widget _myTag({String? data}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        color: DSColors.white,
        border: Border.all(width: 1.5, color: DSColors.color_FF6300),
      ),
      child: DSText(data: data, style: _tagStyle),
    );
  }

  ///  标签
  Widget _baoYouTag({String? data}) {
    return Container(
        width: 80,
        padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          color: DSColors.color_FF6300,
          border: Border.all(width: 1.5, color: DSColors.color_FF6300),
        ),
        child: Row(
          children: [
            DSText(data: '邮', style: TextStyle(color: DSColors.white)),
            Expanded(
                child: Container(
              color: DSColors.white,
            ))
            // child: Text(data ?? '物流商品', style: _tagStyle))),
          ],
        ));
  }
}
