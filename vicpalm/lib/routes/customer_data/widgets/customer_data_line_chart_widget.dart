import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_of_line_chart_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 客户数据柱状图组件
class CustomerDataLineChartWidget extends GetView<CustomerDataController> {
  /// 构造
  const CustomerDataLineChartWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final _orders = controller.customerDataStatisticsOfLineChart.order ??
          <CustomerDataStatisticsOfLineChartOrder>[];
      if (_orders.isEmpty) {
        return const SizedBox.shrink();
      }
      return Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: context.color_primary,
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text(
                      '下单',
                      style: context.t12.fw500.color_white(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: context.color_primary2,
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text(
                      '支付',
                      style: context.t12.fw500.color_white(context),
                    ),
                  )
                ],
              ),
              AspectRatio(
                aspectRatio: 1.5,
                child: BarChart(
                  _getData(context, _orders),
                  swapAnimationDuration: const Duration(milliseconds: 250),
                ),
              ),
            ],
          ),
        );
      });
    });
  }

  BarChartData _getData(
    BuildContext context,
    List<CustomerDataStatisticsOfLineChartOrder> orders,
  ) {
    final _barGroups = <BarChartGroupData>[];
    double _minY = 0;
    double _maxY = 0;

    final _orderLength = orders.length;
    for (var i = 0; i < _orderLength; i++) {
      final _order = orders[i];
      final _downCount = (_order.downCount ?? 0).toDouble();
      if (_downCount > _maxY) {
        _maxY = _downCount.toDouble();
      }
      final _payCount = (_order.payCount ?? 0).toDouble();
      if (_payCount > _maxY) {
        _maxY = _payCount.toDouble();
      }
      _barGroups.add(_makeGroupData(context, i, _downCount, _payCount));
    }

    _maxY += 1;

    final _barTouchData = BarTouchData(
      handleBuiltInTouches: true,
      touchTooltipData: BarTouchTooltipData(
        tooltipRoundedRadius: 8,
        tooltipPadding: const EdgeInsets.all(8),
        tooltipBgColor: context.color_black_50,
        getTooltipItem: (
          group,
          groupIndex,
          rod,
          rodIndex,
        ) {
          return BarTooltipItem(
            '${rodIndex == 0 ? '下单' : '支付'}: ${rod.y.toString()}',
            context.t14.fw500.color_white(context),
          );
        },
      ),
    );
    final _gridData = FlGridData(show: true, drawVerticalLine: false);
    final _titlesData = FlTitlesData(
      bottomTitles: SideTitles(
        showTitles: true,
        getTextStyles: (context, value) => context.t12.fw500,
        getTitles: (value) {
          final _index = value.toInt();
          String _title = '';
          if (_index < _orderLength) {
            _title = orders[_index].date ?? '';
          }
          return _title.split('-').skip(1).join('-');
        },
      ),
      rightTitles: SideTitles(showTitles: false),
      topTitles: SideTitles(showTitles: false),
      leftTitles: SideTitles(
        showTitles: true,
        getTextStyles: (context, value) => context.t14.fw500,
        getTitles: (value) {
          if (value == _maxY) {
            return '';
          }
          return value.toString();
        },
      ),
    );
    final _borderData = FlBorderData(
      show: true,
      border: Border(
        bottom: BorderSide(color: context.color_grey3, width: 1),
        left: const BorderSide(color: Colors.transparent),
        right: const BorderSide(color: Colors.transparent),
        top: const BorderSide(color: Colors.transparent),
      ),
    );
    return BarChartData(
      barGroups: _barGroups,
      barTouchData: _barTouchData,
      gridData: _gridData,
      titlesData: _titlesData,
      borderData: _borderData,
      minY: _minY,
      maxY: _maxY,
    );
  }

  BarChartGroupData _makeGroupData(
    BuildContext context,
    int x,
    double y1,
    double y2,
  ) {
    return BarChartGroupData(
      barsSpace: 4,
      x: x,
      barRods: [
        BarChartRodData(
          y: y1,
          colors: [context.color_primary],
          width: 8,
        ),
        BarChartRodData(
          y: y2,
          colors: [context.color_primary2],
          width: 8,
        ),
      ],
    );
  }
}
