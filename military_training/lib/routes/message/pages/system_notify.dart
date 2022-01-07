import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/widgets/layout.dart';
import 'package:military_training/widgets/loader.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';

/// 系统通知
class SystemNotify extends StatefulWidget {
  ///
  const SystemNotify({Key? key}) : super(key: key);

  @override
  _SystemNotifyState createState() => _SystemNotifyState();
}

class _SystemNotifyState extends State<SystemNotify> {
  final dataList = <String>[].obs;

  final loaderController = LoaderController();

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: "系统通知", body: getContent());
  }

  Widget getContent() {
    return Obx(() {
      return Loader(
        controller: loaderController,
        child: ListView.builder(
          itemCount: dataList.length,
          itemBuilder: (BuildContext context, int index) {
            return Layout.column()
                .margin(left: 12, right: 12, bottom: 12)
                .children([
              Layout()
                  .height(40)
                  .center()
                  .child(Text(
                    "2020年01月30日 23:56",
                    style: TextStyle(fontSize: 13, color: DSColors.describe),
                  ))
                  .build(),
              Layout.column()
                  .color(DSColors.white)
                  .padding(left: 12, right: 12)
                  .borderRadiusAll(8)
                  .children([
                Layout.row().children([
                  Icon(
                    Icons.reorder,
                    size: 16,
                    color: DSColors.primaryColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "报名考证审批",
                    style:
                        TextStyle(color: DSColors.primaryColor, fontSize: 15),
                  ),
                ]).build(),
                const SizedBox(height: 12),
                Text(
                  "张三提交的考证报名申请",
                  style: TextStyle(
                      fontSize: 18,
                      color: DSColors.title,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  "您申请的教官资格证报名考试已审批，请悉知。",
                  style: TextStyle(color: DSColors.title, fontSize: 15),
                ),
                const SizedBox(height: 6),
                Text(
                  "提交时间：2022年01月30日",
                  style: TextStyle(color: DSColors.title, fontSize: 15),
                ),
                const SizedBox(height: 16),
                Layout.row()
                    .height(44)
                    .mainAlign(MainAxisAlignment.spaceBetween)
                    .borderOnly(
                        top: BorderSide(color: DSColors.divider, width: 0.5))
                    .children([
                  Text(
                    "查看详情",
                    style: TextStyle(color: DSColors.title, fontSize: 15),
                  ),
                  Icon(
                    MyIcon.icon_arrow_right,
                    size: 12,
                    color: DSColors.describe,
                  ),
                ]).build()
              ]).build(),
            ]).build();
          },
        ),
      );
    });
  }
}
