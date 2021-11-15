import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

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
  final tabList = <TagResponse>[].obs;

  final _controller = Get.put(MerchantNewsController());

  late AliyunOssUploaderController aliYunController;

  TabController? tabController;

  ///  图片、视频列表
  // final uploaderList = <Map<String, Object>>[];

  final uploaderList = <String>[];

  ///  3D
  late var threeD = <String, Object>{};

  /// 是否展示名片
  final isShowCard = true.obs;

  /// 是否同步分店
  final isShowShop = true.obs;

  ///  视频封面时间
  final _videoImageFrame = 1000.obs;

  /// 描述
  final message = TextEditingController();

  /// 字体样式
  TextStyle get _titleStyle => const TextStyle(fontSize: 14);
  TextStyle get _moneyStyle =>
      TextStyle(fontSize: 12, color: DSColors.color_FF6300);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTabList();
    aliYunController = AliyunOssUploaderController(
      pickAssetsProps: const AliyunOssUploaderPickAssetsProps(
        requestType: RequestType.image,
        specialPickerType: SpecialPickerType.wechatMoment,
      ),
    );
  }

  Future<void> getTabList() async {
    _controller.getTypeList().then((value) {
      tabController = TabController(length: value.length, vsync: this);
      value[0].isSelect = true;
      tabList.addAll(value);
    });
  }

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
                  child: Obx(() => tabList.isEmpty
                      ? Container()
                      : DSTabBar(
                          controller: tabController,
                          isScrollable: true,
                          indicatorColor: Colors.white,
                          tabs: tabList
                              .map((element) => DSTabBarTab(
                                    icon: Container(
                                        decoration: BoxDecoration(
                                            color: element.isSelect!
                                                ? const Color.fromARGB(
                                                    100, 199, 223, 241)
                                                : Colors.white,
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(13))),
                                        padding: const EdgeInsets.fromLTRB(
                                            10, 5, 10, 5),
                                        child: DSText(data: element.typeName)),
                                  ))
                              .toList(),
                          onTap: (index) {
                            final temp = <TagResponse>[];
                            for (final list in tabList) {
                              list.isSelect = false;
                              temp.add(list);
                            }
                            temp[index].isSelect = true;
                            tabList.clear();
                            tabList.addAll(temp);
                          },
                        ))),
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
        Text(
          "照片或视频",
          style: TextStyle(color: DSColors.black, fontSize: 14),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          "最多上传9张图片或1个视频",
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
        const SizedBox(height: 12),
        DSFilePicker(
          column: 3,
          max: 9,
          fileType: FileType.media,
          fileList: uploaderList,
          callBack: (list) {
            for (final temp in list) {
              if (temp.state == 0 && temp.url != null) {
                uploaderList.add(temp.url!);
              }
            }
          },
          addBuilder: (BuildContext context, Size size, Function action) {
            return DSTouchable(
              onPress: () {
                action();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image,
                    size: 25,
                    color: DSColors.color_E5,
                  ),
                  const SizedBox(height: 6),
                  Text("图片/视频",
                      style: TextStyle(color: DSColors.color_E5, fontSize: 10)),
                ],
              ),
            );
          },
        ),
        /*
        AliyunOssUploader(
          controller: aliYunController,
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
          onChangeSuccess: (value) async {
            if (value.isNotEmpty) {
              uploaderList.clear();
              for (var list in value) {
                if (list.isImage) {
                  if (await _controller.scanImageFlag(url: list.url)) {
                    var t = <String, Object>{
                      "type": "image",
                      "value": list.url as Object
                    };
                    uploaderList.add(t);
                  } else {
                    DSToast.show(text: '图片违规');
                  }
                }
                if (list.isVideo) {
                  var t = <String, Object>{
                    "type": "video",
                    "value": list.url!,
                    "image":
                        "${list.url}?x-oss-process=video/snapshot,t_${_videoImageFrame.value},f_jpg"
                  };
                  uploaderList.add(t);
                }
              }
            }
          },
        )
        */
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
          onChangeSuccess: (value) async {
            if (value.isNotEmpty) {
              for (var list in value) {
                final _result =
                    await _controller.convertImageInfo(url: list.url);
                if (_result.desUri != null) {
                  threeD = <String, Object>{
                    "type": "link",
                    "value": _result.desUri!,
                    "image": _result.srcUri!,
                    "is3D": true
                  };
                }
              }
            }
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
        Obx(
          () => Column(
            children: _controller.chooseList
                .map(
                  (e) => Container(
                    height: 60,
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                    decoration: BoxDecoration(
                      color: DSColors.color_F8,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        Image.network(
                          Commons.getGoodsImg(e.fileJson!)[0].toString(),
                          width: 50,
                          height: 50,
                        ),
                        const SizedBox(width: 5),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DSText(data: e.title, style: _titleStyle),
                            DSText(
                              data:
                                  "￥${e.maxPriceYuan!.substring(0, e.maxPriceYuan!.length - 3)}",
                              style: _moneyStyle,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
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

  void submit() {
    String type = '';
    String typeName = '';
    String description = message.text.trim();
    for (final list in tabList) {
      if (list.isSelect!) {
        type = list.type!;
        typeName = list.typeName!;
      }
    }
    /*
    _controller.publishNews(
      type: type,
      typeName: typeName,
      description: description,
      uploaderData: uploaderList,
      threeData: threeD,
      clerk: isShowCard.value ? 1 : 0,
      syncToBranch: isShowShop.value.toString(),
    );

     */
  }

  void typeEdit() {
    Get.toNamed<dynamic>(UserPageKeys.merchantNewsType);
  }

  void chooseGoods() {
    Get.toNamed<dynamic>(UserPageKeys.chooseGoodsPage);
  }
}
