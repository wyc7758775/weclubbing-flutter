import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///入驻消息item
class MessageSettle extends StatelessWidget {
  ///
  const MessageSettle({
    Key? key,
    required this.data,
  }) : super(key: key);

  ///数据
  final MessageCenterList data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 500,
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16.0), topRight: Radius.circular(16.0))),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(child: SizedBox()),
              SizedBox(
                child: Text(
                  "选择缴费途径",
                  style: context.t16.normal,
                ),
              ),
              const Expanded(child: SizedBox()),
              DSTouchable(
                onPress: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.close,
                  size: 26,
                  color: context.color_black,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
