import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_bottom_bar_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_util.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

class shareListType {
  final Widget icon;

  final String text;

  shareListType({required this.icon, required this.text});
}

/// 名片-item
class CardItemPage extends StatefulWidget {
  /// 构造函数
  CardItemPage({
    Key? key,
    this.item,
    this.shareList,
    this.isIntelligentControl = false,
    this.isVerify = false,
    this.onDataAnalysis,
    this.onOperatingPoint,
    this.onFail,
    this.onShareItem,
    this.onItem,
    this.onLive,
  }) : super(key: key);

  /// 数据模型
  CardInfoResponseData? item;

  /// 分享列表
  List<shareListType>? shareList;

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
  Function(CardInfoResponseData? item)? onItem;

  /// item头像直播点击事件
  Function(CardInfoResponseData? item)? onLive;

  @override
  _CardItemPageState createState() => _CardItemPageState();
}

class _CardItemPageState extends State<CardItemPage> {
  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  Map<String, Object>? showData;

  /// 是否显示遮罩层
  bool isShowMask = false;

  /// item左边主体
  Widget leftView(Color color) {
    var headImg = widget.item?.merchantType == "365"
        ? widget.item?.headimg
        : widget.item?.merchantHeadimg ?? widget.item?.merchantBgUrls?[0];

    final companyRoleIcon =
        showData != null && showData!["companyRoleIcon"] != null
            ? showData!["companyRoleIcon"]
            : "";

    return DSTouchable(
      onPress: () {
        if (widget.onLive != null &&
            widget.item?.live != null &&
            widget.item?.live == "1") {
          widget.onLive!(widget.item);
        }
      },
      child: Stack(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              // image: DecorationImage(
              //   image: NetworkImage(
              //     headImg ?? "",
              //   ),
              //   fit: BoxFit.cover,
              // ),
              border: Border.all(
                color: color,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: DSImage.network(
                headImg ?? "",
                // width: 50,
                // height: 50,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 2,
            left: 2,
            child: DSImage.asset(
              companyRoleIcon.toString(),
              width: 24,
              height: 24,
            ),
          ),
          if (widget.item?.live == "1")
            Positioned(
              bottom: 0,
              child: DSTouchable(
                onPress: () {},
                child: Container(
                  width: 64,
                  height: 15,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "直播中...",
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFFFFECC7),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget merchant365LogoText() {
    if (widget.item?.merchantType != '365') return Container();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s8,
        vertical: context.wbSize.s2,
      ),
      margin: EdgeInsets.only(
        left: context.wbSize.s8,
      ),
      decoration: BoxDecoration(
        color: context.color_ffffff.withOpacity(0.2),
        borderRadius: BorderRadius.circular(context.wbSize.radius12),
      ),
      child: Text(
        "智能名片",
        style: context.t11.color_ffffff(context),
      ),
    );
  }

  bool isShowMyTeam() {
    return (widget.item?.memberCount != null && widget.item?.role != 0) &&
        (widget.item?.merchantType != "365" &&
            widget.item?.merchantType != "365store");
  }

  /// item右边主体
  Widget rightView(Color color) {
    final company = widget.item?.merchantType == "365"
        ? widget.item?.name
        : widget.item?.merchantName ?? widget.item?.company;

    final mName = widget.item?.merchantType == "365"
        ? widget.item?.merchantName ?? widget.item?.company
        : widget.item?.name;

    final position = widget.item?.position ?? "职位";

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
                    // widget.item?.merchantName ?? "",
                    company ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: context.t16.bold
                        .color_primary(context)
                        .copyWith(color: color),
                    // style: TextStyle(
                    //   fontWeight: FontWeight.bold,
                    //   color: color,
                    // ),
                  ),
                ),
                // if (!widget.isVerify!)
                //   DSTouchable(
                //     onPress: () {
                //       if (!isShowMask) {
                //         isShowMask = true;
                //       }
                //       setState(() {});
                //     },
                //     child: Icon(
                //       Icons.more_vert,
                //       color: color,
                //     ),
                //   ),
              ],
            ),
            Column(
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        mName ?? "公司",
                        overflow: TextOverflow.ellipsis,
                        style: context.t14
                            .color_primary(context)
                            .copyWith(color: color),
                      ),
                    ),
                    if (widget.item?.role == 1 || widget.item?.role == 0)
                      Text(
                        widget.item?.role == 1 ? " 事业合伙人" : " 共享合伙人",
                        overflow: TextOverflow.ellipsis,
                        style: context.t14
                            .color_primary(context)
                            .copyWith(color: color),
                      ),
                    merchant365LogoText(),
                  ],
                ),
                SizedBox(
                  height: context.wbSize.s2,
                ),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        position,
                        overflow: TextOverflow.ellipsis,
                        style: context.t14
                            .color_primary(context)
                            .copyWith(color: color),
                      ),
                    ),
                    if (isShowMyTeam())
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
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ///
  bool isMainStore() {
    return ['mainStore', 'branchStore'].contains(widget.item?.merchantType);
  }

  ///
  bool isChanmert() {
    return (['365', 'ultimate', 'mainStore', 'branchStore']
                .contains(widget.item?.merchantType) ||
            ['365', '1365'].contains(widget.item?.clerkSourceType) ||
            isSale365()) &&
        widget.item?.merchantType != "official";
  }

  /// 是否购买过365
  bool isSale365() {
    return userInfo.assetMark != null && userInfo.assetMark == "data_analysis";
  }

  /*

  /// 旧代码,留档, 已将代码抽到CardItemBottomBarPage组件中,


  /// 数据分析左边视图
  Widget dataAnalysisLeftVIew({Color color = Colors.black}) {
    return DSTouchable(
      onPress: () {
        if (widget.item?.status == 2) {
          DSToast.show(text: "您还未通过审核，无法进入!");
          return;
        }
        if (widget.onDataAnalysis != null) {
          widget.onDataAnalysis!(0);
        }
      },
      style: TextButton.styleFrom(primary: color),
      child: Row(
        children: const [
          Icon(
            Icons.data_saver_on,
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
    );
  }

  /// 数据分析右边视图
  Widget dataAnalysisRightVIew({Color color = Colors.black}) {
    return Row(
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
            if (widget.item?.merchantCode != "temporary" &&
                widget.item?.status == 2) {
              DSToast.show(text: "待审核中不能进入");
              return;
            }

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
    );
  }

  /// 数据分析
  Widget dataAnalysisVIew(Color color) {
    bool _isShowRight() {
      if (!isChanmert()) return false;
      if (isMainStore() && isChanmert()) return true;
      if (!isMainStore() && isChanmert()) return false;
      return false;
    }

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
            child: _isShowRight()
                ? dataAnalysisLeftVIew(color: color)
                : Container(),
          ),
          if (!isMainStore() || !isChanmert())
            Container(
              width: 1,
              height: 16,
              color: color,
            ),
          Expanded(
            flex: 2,
            child: isChanmert()
                ? dataAnalysisRightVIew(color: color)
                : Container(),
          ),
        ],
      ),
    );
  }
  */

  /// 处理遮罩视图
  Widget handleIsShowMaskView() {
    return Positioned(
      top: 0,
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        color: Colors.black.withOpacity(0.5),
        // color: Colors.orange,
        padding: EdgeInsets.only(left: context.wbSize.s12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.transparent,
                alignment: Alignment.center,
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    // crossAxisSpacing: 20,
                    mainAxisSpacing: context.wbSize.s12,
                    // childAspectRatio: 1.5,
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
                          SizedBox(
                            height: context.wbSize.s4,
                          ),
                          Text(
                            widget.shareList![index].text,
                            overflow: TextOverflow.ellipsis,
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
            handleCloseBtnView(),
          ],
        ),
      ),
    );
  }

  /// 处理遮罩关闭按钮显示视图
  Widget handleCloseBtnView() {
    return Container(
      // color: Colors.white,
      padding: const EdgeInsets.all(8.0),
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
          size: 24,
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

  /// 审核中
  Widget underReview() {
    return Positioned(
      right: 10,
      bottom: 0,
      child: DSText(
        data: "审核中",
        style: TextStyle(
          color: DSColors.red,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    showData = CardUtil.getStylesByMerchantType(item: widget.item);

    /// 字体颜色
    Color color = showData != null && showData!["fontColor"] != null
        ? showData!["fontColor"] as Color
        : Colors.black;

    final imageBackgroundSource =
        showData != null && showData!["imageBackgroundSource"] != null
            ? showData!["imageBackgroundSource"]
            : "";

    /// 判断名片是否有效
    final isAbleDelete = showData != null && showData!["isAbleDelete"] != null
        ? showData!["isAbleDelete"] as bool
        : false;

    return GestureDetector(
      onTap: () {
        if (widget.onItem != null && !isAbleDelete && !isShowMask) {
          widget.onItem!(widget.item);
        }
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  // image: NetworkImage(
                  //   'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fn.sinaimg.cn%2Fsinacn10104%2F209%2Fw1080h729%2F20190818%2F5ffc-ichcymw6092344.jpg&refer=http%3A%2F%2Fn.sinaimg.cn&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1628751484&t=92690adf7b36e1be653d20e405bc74aa',
                  // ),
                  image: AssetImage(
                    imageBackgroundSource.toString(),
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Stack(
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
                      if (widget.isVerify!) underReview(),
                    ],
                  ),

                  /// 旧代码判断条件
                  // if (widget.isIntelligentControl! && !widget.isVerify!)
                  ///

                  if (widget.isIntelligentControl!)
                    CardItemBottomBarPage(
                      isShowLeft: isMainStore(),
                      isShowRight: isChanmert(),
                      fontColor: color,
                      item: widget.item,
                      onDataAnalysis: widget.onDataAnalysis,
                      onOperatingPoint: widget.onOperatingPoint,
                    ),
                ],
              ),
            ),
            if (isShowMask) handleIsShowMaskView(),
            // if (isShowMask) handleCloseBtnView(),
            // if (widget.isFail!) handleCardFailMaskView(),
            if (isAbleDelete) handleCardFailMaskView(),
            // if (widget.isVerify!) underReview(),
          ],
        ),
      ),
    );
  }
}
