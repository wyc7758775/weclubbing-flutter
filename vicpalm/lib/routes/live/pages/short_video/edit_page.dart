import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';

/// 直播-短视频编辑
@GetXRouteGetPage(name: LiveShortVideoPageKeys.liveShortVideoEditPage)
class LiveShortVideoEditPage extends StatefulWidget {
  ///
  const LiveShortVideoEditPage({Key? key}) : super(key: key);

  @override
  _LiveShortVideoEditPageState createState() => _LiveShortVideoEditPageState();
}

class _LiveShortVideoEditPageState extends State<LiveShortVideoEditPage> {
  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

  /// 标题输入框控制器
  final titleController = TextEditingController();

  ///  item
  late LiveGetShortVideoListItem item;

  @override
  void initState() {
    super.initState();
    item = (Get.arguments ?? LiveGetShortVideoListItem())
        as LiveGetShortVideoListItem;
    item.title != null ? titleController.text = item.title! : null;
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "发布",
      titleStyle: context.t16.color_white(context),
      leadingColor: DSColors.white,
      appBarColor: const Color.fromARGB(255, 31, 35, 47),
      backgroundColor: const Color.fromARGB(255, 31, 35, 47),
      body: Column(
        children: [
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              video(),
              Text("链接商品", style: context.t14.color_white(context)),
              goods(),
            ],
          )),
          bottom()
        ],
      ),
    );
  }

  ///  视频
  Widget video() {
    return Container(
      height: 120,
      width: MediaQuery.of(context).size.width - 24,
      margin: const EdgeInsets.fromLTRB(0, 20, 0, 20),
      decoration: BoxDecoration(
          color: const Color.fromARGB(255, 92, 94, 109),
          borderRadius: BorderRadius.circular(12.0)),
      child: Row(
        children: [
          const SizedBox(width: 12),
          DSTouchable(
            onPress: _changeImage,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Stack(
                  children: [
                    Obx(
                      () => DSImage.network(
                        _shortVideoController.draftVideoImage,
                        width: 90,
                        height: 90,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: Container(
                        decoration: const BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(8),
                                bottomRight: Radius.circular(8))),
                        padding: const EdgeInsets.fromLTRB(8, 3, 8, 4),
                        child: Text(
                          "更换封面",
                          style: context.t11.color_white(context),
                        ),
                      ),
                    )
                  ],
                )),
          ),
          Flexible(
              child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: TextField(
                    controller: titleController,
                    maxLength: 28,
                    maxLines: 1,
                    style: context.t16.color_white(context),
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "请添加视频标题",
                        hintStyle: context.t16.color_white(context),
                        counterText: ""),
                  ))),
        ],
      ),
    );
  }

  ///  商品
  Widget goods() {
    String headImg = "";
    String? typeCode = item.orderEvent?.typeCode;
    if (item.orderEvent?.image != null) {
      final list = Commons.getGoodsImg(item.orderEvent?.image);
      if (list.isNotEmpty) {
        headImg = list[0].toString();
      }
    }
    return DSTouchable(
      onPress: _changeGoods,
      child: Container(
        height: 120,
        width: MediaQuery.of(context).size.width - 24,
        margin: const EdgeInsets.fromLTRB(0, 12, 0, 20),
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 92, 94, 109),
            borderRadius: BorderRadius.circular(12.0)),
        child: Row(
          children: [
            const SizedBox(width: 12),
            ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Stack(
                  children: [
                    DSImage.network(
                      headImg,
                      width: 100,
                      height: 100,
                      fit: BoxFit.fitWidth,
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: Container(
                        decoration: const BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(8),
                                bottomRight: Radius.circular(8))),
                        padding: const EdgeInsets.fromLTRB(8, 3, 8, 4),
                        child: Text(
                          "更换商品",
                          style: context.t11.color_white(context),
                        ),
                      ),
                    )
                  ],
                )),
            Expanded(
                child: Container(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.orderEvent?.name ?? "",
                    style: context.t16.color_white(context),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "￥${(item.orderEvent?.minPrice ?? 0) / 100}0",
                    style: context.t14.color_red(context),
                  ),
                  Expanded(child: Container()),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(4, 2, 4, 2),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: DSColors.black12),
                        child: Text(
                          typeCode == 'virtual'
                              ? '虚拟商品'
                              : typeCode == 'deposit'
                                  ? '定金商品'
                                  : typeCode == 'logistics'
                                      ? '物流商品'
                                      : typeCode == 'service'
                                          ? '到店商品'
                                          : typeCode == 'estate'
                                              ? '定金商品'
                                              : "",
                          style: context.t12.color_white(context),
                        ),
                      ),
                      //用户裂变 字段里面没有
                      /*
                      Container(
                        padding: const EdgeInsets.fromLTRB(4, 2, 4, 2),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: DSColors.black12),
                        child: Text(
                          typeCode == 'original'
                              ? '原价商品'
                              : item.orderEvent?.eventTypeName ?? "",
                          style: context.t12.color_white(context),
                        ),
                      ),
                      */
                    ],
                  )
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }

  ///  底部
  Widget bottom() {
    return Container(
      color: const Color(0xff252537),
      padding: const EdgeInsets.all(12),
      child: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Row(
          children: [
            DSTouchable(
              onPress: _draft,
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(children: [
                  DSImage.asset(
                    "assets/images/im/draft@3x.png",
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(height: 4),
                  Text("草稿箱", style: context.t14.color_white(context))
                ]),
              ),
            ),
            DSTouchable(
                onPress: _confirm,
                child: Container(
                  height: 40,
                  width: MediaQuery.of(context).size.width - 90 - 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: DSColors.main_color_blue,
                      borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    "发布上平台审核",
                    style: context.t16.fw600.color_white(context),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  void _confirm() {
    if (item.id != null) {
      _shortVideoController.shortVoidEdit(
          eventCodes: item.orderEvent?.code ?? "",
          description: titleController.text,
          id: item.id.toString(),
          merchantCode: item.merchantCode ?? "",
          isDraft: 0);
    } else {
      _shortVideoController.shortVoidPublish(
        merchantCode: item.merchantCode ?? "",
        eventCodes: item.orderEvent?.code ?? "",
        description: titleController.text,
      );
    }
  }

  void _draft() {
    if (item.id != null) {
      _shortVideoController.shortVoidEdit(
          eventCodes: item.orderEvent?.code ?? "",
          description: titleController.text,
          id: item.id.toString(),
          merchantCode: item.merchantCode ?? "");
    } else {
      _shortVideoController.shortVoidPublish(
          merchantCode: item.merchantCode ?? "",
          eventCodes: item.orderEvent?.code ?? "",
          description: titleController.text,
          isDraft: 1);
    }
  }

  void _changeImage() async {
    await Get.toNamed<dynamic>(LiveShortVideoPageKeys.selectImagePage)!
        .then((dynamic value) {
      if (value != null) {
        _shortVideoController.draftVideoImage = (value as String);
      }
    });
  }

  void _changeGoods() async {
    await Get.toNamed<dynamic>(
        LiveShortVideoPageKeys.liveShortVideoSelectGoodsListPage);
    final selectedGoods = _shortVideoController.selectedGoods;
    final temp = LiveGetShortVideoListItemOrderEvent();
    temp.name = selectedGoods.title;
    temp.image = selectedGoods.fileJson;
    temp.minPrice = selectedGoods.minPrice;
    temp.eventType = selectedGoods.typeCode;
    temp.code = selectedGoods.code;
    temp.typeCode = selectedGoods.product?.typeCode;
    temp.eventTypeName = selectedGoods.typeCode;
    item.orderEvent = temp;
    setState(() {});
  }
}
