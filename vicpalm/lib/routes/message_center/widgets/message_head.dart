import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/controller/message_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///消息头部
class MessageHead extends StatefulWidget {
  ///
  const MessageHead({
    Key? key,
    required this.data,
  }) : super(key: key);

  ///消息数据
  final MessageCenterList data;

  @override
  _MessageHead createState() => _MessageHead();
}

class _MessageHead extends State<MessageHead> {
  final _controller = Get.find<MessageCenterController>();
  //是否显示红点  1已读，0未读
  final isRead = 0.obs;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isRead.value = widget.data.isRead ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    dynamic json = jsonDecode(widget.data.json ?? "");
    String title = widget.data.title ?? "";
    if (title.length > 10) {
      title = title.substring(0, 9) + "..";
    }
    final merchantCode =
        json["merchantCode"] != null ? json["merchantCode"] as String : "";
    final merchantName =
        json["merchantName"] != null ? json["merchantName"] as String : "";
    final merchantHeadimg = json["merchantHeadimg"] != null
        ? json["merchantHeadimg"] as String
        : "";
    final time = widget.data.modifiedTime ?? 0;
    String dayTime =
        DateTime.fromMillisecondsSinceEpoch(time).format(format: "yyyy-MM-dd");
    final startTime = DateTime.fromMillisecondsSinceEpoch(time).toLocal();
    final endTime = DateTime.now();
    int difDay = endTime.difference(startTime).inDays;

    if (difDay == 0) {
      dayTime =
          DateTime.fromMillisecondsSinceEpoch(time).format(format: "HH:mm");
    } else if (difDay == 1) {
      dayTime = "昨天";
    } else if (difDay > 1 && difDay < 365) {
      var day = difDay.toString();
      dayTime = day + "天前";
    }
    return SizedBox(
      height: 40,
      child: Column(
        children: [
          if (merchantCode != "" && merchantName != "")
            Row(
              children: [
                if (merchantHeadimg != "")
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: DSImage.network(merchantHeadimg,
                        width: 20,
                        height: 20,
                        borderRadius: BorderRadius.circular(10)),
                  ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 100,
                  child: Text(merchantName, style: context.t12.normal),
                ),
                const Expanded(child: SizedBox()),
                DSTouchable(
                  child: Row(
                    children: [
                      Text(title, style: context.t12.light),
                      const SizedBox(width: 8),
                      Text(dayTime, style: context.t11.light),
                      Icon(
                        Icons.keyboard_arrow_right,
                        size: 16,
                        color: context.color_grey3,
                      ),
                    ],
                  ),
                )
              ],
            ),
          if (merchantCode == "" || merchantName == "")
            Row(
              children: [
                SizedBox(
                    width: 160, child: Text(title, style: context.t12.normal)),
                const Expanded(child: SizedBox()),
                Text(dayTime, style: context.t11.light),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 16,
                  color: context.color_grey3,
                ),
              ],
            )
        ],
      ),
    );
  }

  ///点击详情
  void openDetail() {
    isRead.value = 1;
  }
}
