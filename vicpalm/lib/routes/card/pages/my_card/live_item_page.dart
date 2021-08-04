import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/staggered_item_page.dart';
import 'package:flutter/material.dart';

/// 我的名片-直播item
class LiveItemPage extends StatefulWidget {
  /// 构造函数
  const LiveItemPage({Key? key, this.item}) : super(key: key);

  /// item
  final GetCardLiveResponseData? item;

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
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 92,
      padding: const EdgeInsets.symmetric(
        horizontal: 2,
      ),
      // color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 42,
                height: 42,
                padding: const EdgeInsets.all(2),
                // color: Colors.red,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFF75171),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: RotationTransition(
                  turns: _animationController
                    ..addStatusListener((status) {
                      if (status == AnimationStatus.completed) {
                        _animationController.reset();
                        _animationController.forward();
                      }
                    }),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                      widget.item?.merchantHeadimgUrl[0] ?? "",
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
          Text(
            widget.item?.merchantName ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
