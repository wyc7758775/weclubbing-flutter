import 'dart:math' as math;

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

class shareListType {
  final Widget icon;

  final String text;

  shareListType({required this.icon, required this.text});
}

/// 名片-itemmanagement
class CardItemPage extends StatefulWidget {
  /// 构造函数
  CardItemPage({
    Key? key,
    this.item,
    this.shareList,
    this.isFail = false,
    this.isIntelligentControl = false,
    this.isVerify = false,
    this.onDataAnalysis,
    this.onOperatingPoint,
    this.onFail,
    this.onShareItem,
    this.onItem,
  }) : super(key: key);

  /// 数据模型
  GetMyCardResponseData? item;

  /// 分享列表
  List<shareListType>? shareList;

  /// 是否失效
  bool? isFail;

  /// 是否是智控
  bool? isIntelligentControl;

  /// 是否是审核状态
  bool? isVerify;

  /// 数据分析
  Function(int? value)? onDataAnalysis;

  /// 经营点
  Function()? onOperatingPoint;

  /// 失效点击事件
  Function()? onFail;

  /// 分享点击事件
  Function(int)? onShareItem;

  /// item点击事件
  Function(GetMyCardResponseData? item)? onItem;

  @override
  _CardItemPageState createState() => _CardItemPageState();
}

class _CardItemPageState extends State<CardItemPage> {
  /// 是否显示遮罩层
  bool isShowMask = false;

  /// item左边主体
  Widget leftView(Color color) {
    return ClipRRect(
      child: Stack(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  // 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  widget.item?.merchantHeadimg ?? '',
                ),
                fit: BoxFit.cover,
              ),
              border: Border.all(
                color: color,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Positioned(
            top: 0,
            left: -17,
            child: Transform.rotate(
              angle: -math.pi / 4,
              child: Container(
                width: 55,
                height: 20,
                padding: const EdgeInsets.only(bottom: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                  ),
                ),
                alignment: Alignment.bottomCenter,
                child: const Text(
                  "旗舰",
                  style: TextStyle(
                    fontSize: 8,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// item右边主体
  Widget rightView(Color color) {
    return Expanded(
      child: Container(
        height: 64,
        // color: Colors.orange,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    // "${widget.item?.name}+ id: ${widget.item?.id}",
                    // widget.item?.name ?? "",
                    widget.item?.merchantName ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
                if (!widget.isVerify!)
                  DSTouchable(
                    onPress: () {
                      if (!isShowMask) {
                        isShowMask = true;
                      }
                      setState(() {});
                    },
                    child: Icon(
                      Icons.more_vert,
                      color: color,
                    ),
                  ),
              ],
            ),
            Text(
              "${widget.item?.name}·${widget.item?.role == 1 ? "事业合伙人" : "共享合伙人"}",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: color,
              ),
            ),
            Row(
              children: [
                Flexible(
                  child: Text(
                    widget.item?.position ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      color: color,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(20),
                    ),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Text(
                    '我的团队${widget.item?.memberCount}人',
                    style: TextStyle(
                      fontSize: 10,
                      color: color,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 数据分析
  Widget dataAnalysisVIew(Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.black12,
      ),
      child: Row(
        children: [
          Expanded(
            child: DSTouchable(
              onPress: () {
                if (widget.onDataAnalysis != null) {
                  widget.onDataAnalysis!(0);
                }
              },
              style: TextButton.styleFrom(primary: color),
              child: Row(
                children: const [
                  Icon(
                    Icons.add_circle_outline,
                    size: 14,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "数据分析",
                    style: TextStyle(
                      fontSize: 11,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 1,
            height: 16,
            color: color,
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(20),
                    ),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Text(
                    '总部店铺',
                    style: TextStyle(
                      fontSize: 11,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                DSTouchable(
                  onPress: () {
                    if (widget.onOperatingPoint != null) {
                      widget.onOperatingPoint!();
                    }
                  },
                  style: TextButton.styleFrom(primary: color),
                  child: Row(
                    children: [
                      Text(
                        "公司经营点:${widget.item?.branchCount}",
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 处理遮罩视图
  Widget handleIsShowMaskView() {
    return Positioned(
      top: 0,
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        color: Colors.black.withOpacity(0.5),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 20,
              mainAxisSpacing: 5,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (BuildContext context, int index) {
              return DSTouchable(
                onPress: () {
                  if (widget.onShareItem != null) {
                    widget.onShareItem!(index);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget.shareList![index].icon,
                    Text(
                      widget.shareList![index].text,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
            itemCount: widget.shareList!.length,
          ),
        ),
      ),
    );
  }

  /// 处理遮罩关闭按钮显示视图
  Widget handleCloseBtnView() {
    return Positioned(
      right: 10,
      top: 10,
      child: DSTouchable(
        onPress: () {
          if (isShowMask) {
            isShowMask = false;
          }
          setState(() {});
        },
        child: const Icon(
          Icons.close,
          color: Colors.white,
        ),
      ),
    );
  }

  /// 处理名片失效遮罩视图
  Widget handleCardFailMaskView() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        color: Colors.black38,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            DSText(
              data: "名片已失效",
              style: TextStyle(
                color: DSColors.white,
                fontSize: 18,
                fontWeight: FontWeight.normal,
              ),
            ),
            DSButton(
              onPress: () {
                if (widget.onFail != null) {
                  widget.onFail!();
                }
              },
              text: "删除",
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color color = Color(0xFF605239);

    return GestureDetector(
      onTap: () {
        if (widget.onItem != null && !widget.isFail! && !isShowMask) {
          widget.onItem!(widget.item);
        }
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fn.sinaimg.cn%2Fsinacn10104%2F209%2Fw1080h729%2F20190818%2F5ffc-ichcymw6092344.jpg&refer=http%3A%2F%2Fn.sinaimg.cn&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1628751484&t=92690adf7b36e1be653d20e405bc74aa',
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        leftView(color),
                        const SizedBox(
                          width: 12,
                        ),
                        rightView(color),
                      ],
                    ),
                  ),
                  if (widget.isIntelligentControl! && !widget.isVerify!)
                    dataAnalysisVIew(color),
                ],
              ),
            ),
            if (isShowMask) handleIsShowMaskView(),
            if (isShowMask) handleCloseBtnView(),
            if (widget.isFail!) handleCardFailMaskView(),
            if (widget.isVerify!)
              Positioned(
                right: 10,
                bottom: 0,
                child: DSText(
                  data: "审核中",
                  style: TextStyle(
                    color: DSColors.red,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
