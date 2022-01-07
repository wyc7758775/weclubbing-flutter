import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_customer_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 客户数据项组件
class CustomerItemWidget extends StatelessWidget {
  /// 构造
  const CustomerItemWidget({
    Key? key,
    required this.item,
  }) : super(key: key);

  /// 客户数据
  final CustomerDataCustomerListItem item;

  @override
  Widget build(BuildContext context) {
    final _image = item.headImg ?? item.customerHeadimg;
    return Container(
      color: context.color_white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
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
                        item.name ?? item.customer ?? '',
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
          ),
          DSGridTheme.merge(
            data: const DSGridThemeData(
              itemContentSpacer: 8,
            ),
            child: DSGrid(
              columnNum: 3,
              children: [
                DSGridItem(
                  iconWidget: Text('总消费金额(元)', style: context.t13.fw500),
                  textWidget: Text(
                    _intStringOrZero(item.views),
                    style: context.t14.fw500.color_grey2(context),
                  ),
                ),
                DSGridItem(
                  iconWidget: Text('带来收益(元)', style: context.t13.fw500),
                  textWidget: Text(
                    _intStringOrZero(item.views),
                    style: context.t14.fw500.color_grey2(context),
                  ),
                ),
                DSGridItem(
                  iconWidget: Text('分享获客量(人)', style: context.t13.fw500),
                  textWidget: Text(
                    _intStringOrZero(item.views),
                    style: context.t14.fw500.color_grey2(context),
                  ),
                ),
                DSGridItem(
                  iconWidget: Text('订单(个)', style: context.t13.fw500),
                  textWidget: Text(
                    _intStringOrZero(item.views),
                    style: context.t14.fw500.color_grey2(context),
                  ),
                ),
                DSGridItem(
                  iconWidget: Text('分享(次)', style: context.t13.fw500),
                  textWidget: Text(
                    _intStringOrZero(item.views),
                    style: context.t14.fw500.color_grey2(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _intStringOrZero(int? value) => value != null ? value.toString() : '0';
}
