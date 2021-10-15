import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/delegate_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/delegate_manage_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/delegate_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 货源代理编辑
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsSourceEditDetails,
    binding: DelegateManageBinding)
class GoodsSourceDetails extends StatefulWidget {
  ///
  const GoodsSourceDetails({Key? key}) : super(key: key);

  @override
  _GoodsSourceDetailsState createState() => _GoodsSourceDetailsState();
}

class _GoodsSourceDetailsState extends State<GoodsSourceDetails> {
  final controller = Get.find<DelegateManageController>();

  /// 标题
  final titleController = TextEditingController();

  /// 描述
  final contentController = TextEditingController();

  /// 分享优惠
  final shareDiscount = false.obs;

  /// 支持退款
  // final

  Future<bool> getData() async {
    controller.getGoodsSourceEditDetails(code: 0);
    return true;
  }

  @override
  void initState() {
    super.initState();

    getData();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈",
      body: Container(),
    );

    /*
    return PageWidget(
        body: SafeArea(
      child: Container(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          children: [
            Expanded(
                child: EasyRefresh(
              onRefresh: getData,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    getClass(),
                    getGoodsMsg(),
                  ],
                ),
              ),
            )),
            getAction(),
          ],
        ),
      ),
    ));

     */
  }

  /// 分类
  Widget getClass() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      color: DSColors.white,
      child: Column(
        children: [
          Container(
            height: 41,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              children: [
                DSText(
                  data: "行业分类",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
              ],
            ),
          ),
          DSTouchable(
            onPress: toClassPicker,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              height: 40,
              child: Row(
                children: [
                  Expanded(
                      child: DSText(
                    data: "商品分类",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  )),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    margin: const EdgeInsets.only(right: 15),
                    decoration: BoxDecoration(
                      color: DSColors.color_F5,
                      borderRadius: BorderRadius.circular(12.5),
                    ),
                    child: DSText(
                      data: "未分类",
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.color_E5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 跳转分类
  void toClassPicker() {}

  /// 标题、描述
  Widget getGoodsMsg() {
    return Container(
      color: DSColors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            height: 40,
            child: Row(
              children: [
                DSText(
                  data: "标题",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              controller: titleController,
              maxLength: 50,
              decoration: const InputDecoration(
                hintText: "请输入标题",
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            height: 40,
            child: Row(
              children: [
                DSText(
                  data: "描述",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              controller: contentController,
              maxLength: 200,
              decoration: const InputDecoration(
                hintText: "请输入描述",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 视频图片
  Widget getImageVideo() {
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "视频图片",
                style: TextStyle(color: DSColors.black3, fontSize: 14),
              ),
              DSTouchable(
                  child: DSText(
                data: "还原删除",
                style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
              )),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          DSText(
            data: "详情长途尺寸高度，宽度不能小于300",
            style: TextStyle(color: DSColors.black9, fontSize: 10),
          ),
          const SizedBox(
            height: 24,
          ),
          Image.network(
            CardCommon.squareImage,
            width: 50,
            height: 50,
          ),
          const SizedBox(
            height: 24,
          ),
          DSText(
            data: "视频时长需要大于5秒小于1分钟，图片最多6张",
            style: TextStyle(color: DSColors.black9, fontSize: 10),
          ),
          const SizedBox(
            height: 24,
          ),
          Image.network(
            CardCommon.squareImage,
            width: 50,
            height: 50,
          ),
        ],
      ),
    );
  }

  /// 规格及库存
  Widget getSku() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          DSTouchable(
            onPress: toSkuPicker,
            child: Row(
              children: [
                Expanded(
                    child: DSText(
                  data: "规格及库存",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                )),
                DSText(
                  data: "更多规格和库存",
                  style: TextStyle(color: DSColors.color_ad4043, fontSize: 10),
                ),
                const SizedBox(
                  width: 4,
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 20,
                  color: DSColors.color_E5,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 18,
          ),
          DSText(
            data: "默认",
            style: TextStyle(fontSize: 10, color: DSColors.black9),
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            children: [
              DSText(
                data: "零售价：￥100   出场即：￥100.00   建议零售价：￥100   库存：0",
                style: TextStyle(color: DSColors.black9, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 规格库存
  void toSkuPicker() {}

  /// 商品属性
  Widget getGoodsAttr() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Container(
            height: 41,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "分享优惠",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                Switch(
                    value: false,
                    activeColor: DSColors.primaryColor,
                    onChanged: (value) {})
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 操作
  Widget getAction() {
    return Container(
      height: 80,
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: DSTouchable(
        onPress: submit,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: DSColors.primaryColor),
          child: Center(
            child: DSText(
              data: "发布商品",
              style: TextStyle(color: DSColors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }

  /// 提交
  void submit() {}
}
