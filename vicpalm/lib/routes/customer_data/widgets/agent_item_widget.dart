import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_agent_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 客户数据项
class AgentItemWidget extends StatelessWidget {
  /// 构造
  const AgentItemWidget({
    Key? key,
    required this.item,
  }) : super(key: key);

  /// 客户数据
  final CustomerDataAgentListItem item;

  @override
  Widget build(BuildContext context) {
    final _image = item.headImg;
    return Container(
      color: context.color_white,
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          if (_image != null && _image.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                clipBehavior: Clip.hardEdge,
                child: DSImage.network(
                  OssHelper.resizeImage(_image),
                  width: 48,
                  height: 48,
                ),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.userName ?? item.merchantName ?? '',
                  style: context.t15.fw500,
                ),
                const SizedBox(height: 8),
                Text(
                  item.phone ?? '',
                  style: context.t14.fw500.color_grey2(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
