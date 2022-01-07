import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/routes/message/pages/system_notify.dart';
import 'package:military_training/widgets/page_widget.dart';

/// 消息
class TabMsg extends StatefulWidget {
  ///
  const TabMsg({Key? key}) : super(key: key);

  @override
  _TabMsgState createState() => _TabMsgState();
}

class _TabMsgState extends State<TabMsg> with KeepAliveParentDataMixin {
  @override
  bool get keptAlive => true;

  final dataList = <String>[].obs;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showLeading: false,
        titleLabel: "消息",
        // action: [
        //   InkWell(
        //     child: Icon(
        //       MyIcon.icon_contacts_outline,
        //       size: 26,
        //       color: DSColors.describe,
        //     ),
        //   )
        // ],
        body: getContent());
  }

  Future<void> _refresh() async {
    await _getData(isRefresh: true);
  }

  Future<void> _getData({bool isRefresh = false}) async {
    if (isRefresh) {
      dataList.clear();
    }

    await Future<dynamic>.delayed(const Duration(seconds: 2));

    for (int i = 0; i < 15; i++) {
      dataList.add(i.toString());
    }
  }

  Widget getContent() {
    return Column(
      children: [
        getNotifyView(),
        const SizedBox(height: 12),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            removeBottom: true,
            child: Obx(() {
              return ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (BuildContext context, int index) {
                  return getMessageView(AppConfig.squareImage, "土木工程2连",
                      "今天军训地点2教前面大草坪", "12月29日", index % 3 == 0);
                },
              );
            }),
          ),
        )
      ],
    );
  }

  Widget getNotifyView() {
    return Column(
      children: [
        InkWell(
          onTap: toSystemNotify,
          child: getMessageView("assets/images/icon_notify.png", "系统通知",
              "您有200条未读消息", "12月10日", true),
        ),
      ],
    );
  }

  void toSystemNotify() {
    Navigator.push<dynamic>(context,
        MaterialPageRoute<dynamic>(builder: (_) => const SystemNotify()));
  }

  Widget getMessageView(
      String image, String title, String describe, String time, bool isNews) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.divider)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          image.startsWith("http")
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                )
              : Image.asset(
                  image,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: DSColors.title, fontSize: 15),
                  ),
                  Text(
                    time,
                    style: TextStyle(color: DSColors.describe, fontSize: 13),
                  )
                ],
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      describe,
                      style: TextStyle(color: DSColors.describe, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (isNews)
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: DSColors.primaryColor),
                    ),
                ],
              )
            ],
          ))
        ],
      ),
    );
  }

  @override
  void detach() {}
}
