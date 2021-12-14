import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/staggered_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的名片-直播item
class LiveItemPage extends StatefulWidget {
  /// 构造函数
  LiveItemPage({
    Key? key,
    required this.itemList,
    this.onTap,
  }) : super(key: key);

  /// item
  final List<GetCardLiveResponseData> itemList;

  /// 点击事件
  Function(GetCardLiveResponseData? item)? onTap;

  @override
  _LiveItemPageState createState() => _LiveItemPageState();
}

class _LiveItemPageState extends State<LiveItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    // _animationController.forward();
    // _animationController.repeat();
  }

  /// 直播标题
  Widget merchantNameView({String? text}) {
    return Text(
      text ?? "",
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: context.t12.copyWith(fontSize: 9),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(widget.itemList.length, (index) {
        final item = widget.itemList[index];
        return DSTouchable(
          onPress: () {
            if (widget.onTap != null) {
              widget.onTap!(item);
            }
          },
          child: Container(
            width: 72,
            // height: 92,
            padding: const EdgeInsets.symmetric(
              horizontal: 2,
            ),
            // color: Colors.red,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: DSColors.color_F75171,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: RepaintBoundary(
                        child: RotationTransition(
                          turns: _animationController,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(
                              item.merchantHeadimgUrl?[0] ?? "",
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 30,
                      height: 14,
                      margin: const EdgeInsets.only(
                        top: 33,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF75171),
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          // StaggeredItemPage(),
                          Text(
                            "直播",
                            style: TextStyle(
                              fontSize: 7,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // SizedBox(
                //   height: 7,
                // ),
                merchantNameView(text: item.merchantName),
              ],
            ),
          ),
        );
      }),
    );
    // return ListView.builder(
    //   // itemCount: _myCardController.cardLiveList.length,
    //   itemCount: widget.itemList.length,
    //   scrollDirection: Axis.horizontal,
    //   itemBuilder: (BuildContext context, int index) {
    //     final item = widget.itemList[index];
    //     return Container(
    //       width: 72,
    //       // height: 92,
    //       padding: const EdgeInsets.symmetric(
    //         horizontal: 2,
    //       ),
    //       color: Colors.red,
    //       alignment: Alignment.center,
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.start,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Stack(
    //             alignment: Alignment.center,
    //             children: [
    //               Container(
    //                 width: 42,
    //                 height: 42,
    //                 padding: const EdgeInsets.all(2),
    //                 decoration: BoxDecoration(
    //                   border: Border.all(
    //                     color: DSColors.color_F75171,
    //                   ),
    //                   borderRadius: BorderRadius.circular(20),
    //                 ),
    //                 child: RotationTransition(
    //                   turns: _animationController,
    //                   child: CircleAvatar(
    //                     radius: 20,
    //                     backgroundImage: NetworkImage(
    //                       item.merchantHeadimgUrl[0],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Container(
    //                 width: 30,
    //                 height: 14,
    //                 margin: const EdgeInsets.only(
    //                   top: 33,
    //                 ),
    //                 decoration: BoxDecoration(
    //                   color: const Color(0xFFF75171),
    //                   border: Border.all(
    //                     color: Colors.white,
    //                     width: 2,
    //                   ),
    //                   borderRadius: BorderRadius.circular(3),
    //                 ),
    //                 alignment: Alignment.center,
    //                 child: Row(
    //                   mainAxisAlignment: MainAxisAlignment.center,
    //                   children: const [
    //                     // StaggeredItemPage(),
    //                     Text(
    //                       "直播",
    //                       style: TextStyle(
    //                         fontSize: 7,
    //                         color: Colors.white,
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //           // SizedBox(
    //           //   height: 7,
    //           // ),
    //           merchantNameView(text: item.merchantName),
    //         ],
    //       ),
    //     );
    //   },
    // );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
