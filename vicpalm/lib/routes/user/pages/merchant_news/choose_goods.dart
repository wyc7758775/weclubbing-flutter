import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

///  wzj 2021/9/17 16:52
///  发布动态下商品选择页
@GetXRouteGetPage(
    name: UserPageKeys.chooseGoodsPage, binding: MerchantNewsBinding)
class ChooseGoodsPage extends GetView<MerchantNewsController> {
  ///  构造
  ChooseGoodsPage({Key? key}) : super(key: key);

  TextStyle get _titleStyle =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
  TextStyle get _moneyStyle =>
      TextStyle(fontSize: 14, color: DSColors.color_FF6300);
  TextStyle get _tagStyle => TextStyle(
      fontSize: 10,
      color: DSColors.color_FF6300,
      backgroundColor: DSColors.white);
  TextStyle get _peopleStyle => TextStyle(fontSize: 12, color: DSColors.black9);

  final _index = 1.obs;

  ///  读数据
  void getData({bool? isRefresh = false}) {
    if (isRefresh!) {
      _index(1);
    } else {
      _index(_index.value + 1);
    }
    controller.getGoodsList(index: _index.value);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: '选择附带商品',
        action: [
          DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: DSText(
                data: '确定',
                style: TextStyle(color: DSColors.blue),
              ))
        ],
        body: Obx(() {
          return EasyRefresh(
            onRefresh: () async {
              getData(isRefresh: true);
            },
            onLoad: () async {
              getData();
            },
            firstRefresh: true,
            enableControlFinishLoad: controller.loadingDisable,
            child: DSGrid(
              columnNum: 2,
              children: controller.goodsList
                  .map((e) => goodsItem(e,
                      width: MediaQuery.of(context).size.width / 2 - 20))
                  .toList(),
            ),
          );
        }));
  }

  ///  wzj 2021/9/17 17:37
  ///  商品item
  Widget goodsItem(GoodsManageReponseList data, {double? width = 200}) {
    return DSTouchable(
        onPress: () {
          data.isChoose = !data.isChoose!;
          if (data.isChoose!) {
            if (controller.chooseList.length < 6) {
              int listIndex = controller.goodsList
                  .indexWhere((element) => element.id == data.id);
              controller.goodsList[listIndex] = data;
              controller.chooseList.add(data);
            } else {
              data.isChoose = !data.isChoose!;
              DSToast.show(text: "最多选择6个商品");
            }
          } else {
            controller.chooseList
                .removeWhere((element) => element.id == data.id);
            int listIndex = controller.goodsList
                .indexWhere((element) => element.id == data.id);
            controller.goodsList[listIndex] = data;
          }
        },
        child: Stack(
          children: [
            Container(
              width: width,
              height: width! * 1.6,
              margin: const EdgeInsets.fromLTRB(12, 12, 0, 0),
              padding: const EdgeInsets.all(0),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(15)),
                color: DSColors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    child: Image.network(
                      Commons.getGoodsImg(data.fileJson!)[0].toString(),
                      fit: BoxFit.fill,
                      width: width,
                      height: width,
                    ),
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 2),
                          SizedBox(
                            width: width - 12,
                            child: DSText(
                                data: data.title,
                                overflow: TextOverflow.ellipsis,
                                style: _titleStyle),
                          ),
                          const SizedBox(height: 2),
                          DSText(
                              data:
                                  '￥${data.maxPriceYuan!.substring(0, data.maxPriceYuan!.length - 3)}',
                              style: _moneyStyle),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              _baoYouTag(
                                  data: (data.product?.typeCode ?? '') ==
                                          "logistics"
                                      ? '物流商品'
                                      : '到店商品'),
                              const SizedBox(width: 5),
                              _myTag(data: data.typeCodeName),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const DSIcon(icon: DSIcons.phone, size: 10),
                              const SizedBox(width: 5),
                              DSText(
                                  data: data.total.toString(),
                                  style: _peopleStyle),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
            if (data.isChoose!)
              Container(
                  width: width,
                  height: width * 1.6,
                  margin: const EdgeInsets.fromLTRB(12, 12, 0, 0),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    color: DSColors.black12,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSIcon(
                        icon: DSIcons.checked,
                        color: DSColors.white,
                        size: 25,
                      ),
                      DSText(
                        data: '已选择',
                        style: TextStyle(color: DSColors.white, fontSize: 25),
                      )
                    ],
                  )),
          ],
        ));
  }

  ///  标签
  Widget _myTag({String? data}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 1, 8, 1),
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
        width: 70,
        height: 18,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: DSColors.color_FF6300,
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          border: Border.all(width: 1.5, color: DSColors.color_FF6300),
        ),
        child: Row(
          children: [
            Container(
                width: 15,
                alignment: Alignment.center,
                color: DSColors.color_FF6300,
                child: DSText(
                    data: '邮',
                    style: TextStyle(color: DSColors.white, fontSize: 12))),
            Container(
                width: 50,
                color: DSColors.white,
                alignment: Alignment.center,
                child: Text(data ?? '物流商品', style: _tagStyle))
          ],
        ));
  }
}
