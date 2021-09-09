import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 企业动态发布
@GetXRouteGetPage(
    name: UserPageKeys.merchantNewsEdit, binding: MerchantNewsBinding)
class MerchantNewsEdit extends StatefulWidget {
  ///
  const MerchantNewsEdit({Key? key}) : super(key: key);

  @override
  _MerchantNewsEditState createState() => _MerchantNewsEditState();
}

class _MerchantNewsEditState extends State<MerchantNewsEdit>
    with SingleTickerProviderStateMixin {
  final tabList = <Tab>[];

  TabController? tabController;

  /// 是否展示名片
  final isShowCard = true.obs;

  /// 是否同步分店
  final isShowShop = true.obs;

  /// 描述
  final message = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "发布动态",
        backgroundColor: DSColors.white,
        action: [
          DSTouchable(
              child: Icon(
            Icons.more_horiz,
            size: 20,
            color: DSColors.black,
          ))
        ],
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        getType(),
                        getArea(),
                        getPictureVideo(),
                        get3DPanorama(),
                        getGoods(),
                        getBusinessCardState(),
                        getShopState(),
                      ],
                    ),
                  ),
                ),
              ),
              getAction(),
            ],
          ),
        ));
  }

  Widget getType() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: DSText(
            data: "发布的动态分类",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: DSColors.black),
          ),
        ),
        SizedBox(
          height: 45,
          child: Row(
            children: [
              Expanded(
                  child: tabController == null
                      ? Container()
                      : TabBar(
                          controller: tabController,
                          tabs: tabList,
                        )),
              DSTouchable(
                onPress: typeEdit,
                child: Container(
                  width: 50,
                  height: 20,
                  alignment: Alignment.centerRight,
                  decoration: BoxDecoration(
                      border: Border(
                          left: BorderSide(
                    color: DSColors.color_E5,
                  ))),
                  child: DSText(
                    data: "编辑",
                    style:
                        TextStyle(color: DSColors.primaryColor, fontSize: 12),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget getArea() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: TextField(
        controller: message,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "说些什么",
          hintStyle: TextStyle(color: DSColors.color_E5, fontSize: 12),
        ),
        maxLength: 500,
        minLines: 3,
        maxLines: 10,
      ),
    );
  }

  Widget getPictureVideo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 24,
        ),
        DSText(
          data: "照片或视频",
          style: TextStyle(color: DSColors.black, fontSize: 14),
        ),
        const SizedBox(
          height: 8,
        ),
        DSText(
          data: "最多上传9张图片或1个视频",
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
        const SizedBox(
          height: 12,
        ),
        AliyunOssUploader(
          props: DSUploaderProps(
              gutter: 0,
              columnNum: 3,
              showUploadWhenMaxCount: false,
              value: [],
              // maxCount: 9,
              uploadWidget: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: Container(
                  decoration: BoxDecoration(color: DSColors.color_EE),
                  child: Center(
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                          border: Border.all(color: DSColors.color_D8),
                          color: DSColors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6))),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image,
                            size: 25,
                            color: DSColors.color_E5,
                          ),
                          const SizedBox(height: 6),
                          DSText(
                              data: "图片/视频",
                              style: TextStyle(
                                  color: DSColors.color_E5, fontSize: 10)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              gridThemeData: const DSGridThemeData(itemHeight: 70)),
          onChangeSuccess: (value) {
            if (value.isNotEmpty) {}
          },
        )
      ],
    );
  }

  Widget get3DPanorama() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 24,
        ),
        DSText(
          data: "3D全景图",
          style: TextStyle(color: DSColors.black, fontSize: 14),
        ),
        const SizedBox(
          height: 10,
        ),
        AliyunOssUploader(
          uploaderThemeData: DSUploaderThemeData(
            uploaderBackgroundColor: DSColors.white,
          ),
          props: DSUploaderProps(
              gutter: 0,
              columnNum: 1,
              showUploadWhenMaxCount: false,
              value: [],
              maxCount: 1,
              uploadWidget: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: Container(
                  decoration: BoxDecoration(color: DSColors.color_EE),
                  child: Center(
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          border: Border.all(color: DSColors.color_D8),
                          color: DSColors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6))),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image,
                            size: 20,
                            color: DSColors.color_E5,
                          ),
                          // const SizedBox(height: 6),
                          DSText(
                              data: "图片",
                              style: TextStyle(
                                  color: DSColors.color_E5, fontSize: 10)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              gridThemeData: DSGridThemeData(
                itemHeight: 50,
                itemColor: DSColors.white,
              )),
          onChangeSuccess: (value) {
            if (value.isNotEmpty) {}
          },
        )
      ],
    );
  }

  Widget getGoods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 24,
        ),
        DSText(
          data: "动态商品",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 14,
          ),
        ),
        const SizedBox(
          height: 6,
        ),
        DSText(
          data: "最多上传6个",
          style: TextStyle(color: DSColors.black9, fontSize: 12),
        ),
        DSTouchable(
          onPress: chooseGoods,
          child: SizedBox(
            height: 65,
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: DSColors.black9),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.shopping_bag,
                      size: 20,
                      color: DSColors.black9,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                DSText(
                  data: "选择附带的商品",
                  style: TextStyle(color: DSColors.black3, fontSize: 12),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget getBusinessCardState() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: DSColors.color_F8,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Obx(() {
        return Row(
          children: [
            Expanded(
                child: DSText(
              data: "展示在名片",
              style: TextStyle(color: DSColors.black3, fontSize: 12),
            )),
            DSText(
              data: isShowCard.value ? "ON" : "OFF",
              style: TextStyle(color: DSColors.black9, fontSize: 14),
            ),
            const SizedBox(
              width: 6,
            ),
            Switch(
                value: isShowCard.value,
                onChanged: (value) {
                  isShowCard(value);
                }),
          ],
        );
      }),
    );
  }

  Widget getShopState() {
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 30),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: DSColors.color_F8,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Obx(() {
        return Row(
          children: [
            Expanded(
                child: DSText(
              data: "同步到分店",
              style: TextStyle(color: DSColors.black3, fontSize: 12),
            )),
            DSText(
              data: isShowShop.value ? "ON" : "OFF",
              style: TextStyle(color: DSColors.black9, fontSize: 14),
            ),
            const SizedBox(
              width: 6,
            ),
            Switch(
                value: isShowShop.value,
                onChanged: (value) {
                  isShowShop(value);
                }),
          ],
        );
      }),
    );
  }

  Widget getAction() {
    return DSTouchable(
      onPress: submit,
      child: Container(
        height: 40,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: DSColors.primaryColor,
        ),
        child: Center(
          child: DSText(
            data: "发布动态",
            style: TextStyle(fontSize: 14, color: DSColors.white),
          ),
        ),
      ),
    );
  }

  void submit() {}

  void typeEdit() {
    Get.toNamed<dynamic>(UserPageKeys.merchantNewsType);
  }

  void chooseGoods() {}
}
