import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///
class LivePushHeadWidgets extends StatefulWidget {
  ///
  const LivePushHeadWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LivePushHeadWidgets> createState() => _LivePushHeadWidgetsState();
}

class _LivePushHeadWidgetsState extends State<LivePushHeadWidgets> {
  ///
  @override
  Widget build(BuildContext context) {
    return _buildCompanyBar();
  }

  Widget _buildCompanyBar() {
    return Positioned(
      top: 0,
      left: 0,
      child: SafeArea(
        left: false,
        top: true,
        right: false,
        bottom: false,
        child: Container(
          margin: const EdgeInsets.only(top: 15, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 208,
                height: 40,
                padding:
                    const EdgeInsets.only(left: 4, right: 8, top: 2, bottom: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                clipBehavior: Clip.hardEdge,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: DSImage.network('', width: 32, height: 32),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '企业的名字啊',
                            maxLines: 1,
                            style: CustomTheme.title4
                                .copyWith(color: Colors.white),
                          ),
                          Text(
                            '2365热度 | 南宁',
                            maxLines: 1,
                            style: CustomTheme.caption1
                                .copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    DSButton(
                      type: DSButtonType.primary,
                      size: DSButtonSize.small,
                      text: '进入店铺',
                      onPress: () {},
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Stack(
                    children: [
                      ...List<int>.generate(6, (int index) => index)
                          .map<Widget>(
                            (e) => Container(
                              margin: EdgeInsets.only(left: e * 18),
                              child: Container(
                                width: 26,
                                height: 26,
                                // margin: const EdgeInsets.only(left: -7),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                clipBehavior: Clip.hardEdge,
                              ),
                            ),
                          )
                          .toList(),
                      Container(
                        margin: const EdgeInsets.only(left: 6 * 18),
                        child: Container(
                          width: 26,
                          height: 26,
                          // margin: const EdgeInsets.only(left: -7),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: const Icon(
                            Icons.close,
                            size: 24,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 26,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    margin: const EdgeInsets.only(left: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    clipBehavior: Clip.hardEdge,
                    alignment: Alignment.center,
                    child: Text(
                      '已有5040人浏览',
                      maxLines: 1,
                      style: CustomTheme.caption1.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onPress(String text) {
    switch (text) {
      case '推流链接':
        break;
      case '镜头':
        break;
      case '录像':
        break;
      case '更多功能':
        print('更多功能');
        showMaterialModalBottomSheet<dynamic>(
            context: context,
            backgroundColor: DSColors.black.withOpacity(0.3),
            builder: (BuildContext context) {
              return Container();
            });
        break;
      case '禁言':
        break;
      case '商品':
        break;
      case '开始直播':
        break;
      case '聊天室':
        break;
      case '视频':
        break;
      case '录播管理':
        break;
      case '权限管理':
        break;
      case '美颜':
        break;
      case '横竖屏':
        break;
      case '账户':
        break;
      case '清晰度':
        break;
      case '设置':
        break;
    }
    // Navigator.pop(context);
  }
}
