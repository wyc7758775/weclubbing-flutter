import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/11/5 15:16
/// 说明: tab模板
class ManageTabTemplate extends StatelessWidget {
  /// 构造函数
  ManageTabTemplate({
    this.title,
    this.onTap,
    this.isShow = false,
    Key? key,
  }) : super(key: key);

  /// 标题
  String? title;

  /// 点击事件
  Function()? onTap;

  /// 是否显示
  bool isShow;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 44,
          // color: _promoterTeamController.currentIndex == index
          //     ? DSColors.black3
          //     : Colors.deepOrange,
          color: DSColors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title ?? "标题",
                style: context.t15.color_primary(context).copyWith(
                      color: isShow ? context.color_primary : DSColors.black,
                    ),
              ),
              SizedBox(
                height: context.wbSize.s4,
              ),
              Container(
                width: 20,
                height: 3,
                decoration: BoxDecoration(
                  color: isShow ? context.color_primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// create by 韦斌 on 2021/11/5 15:29
/// 说明: 二级模板
class ManageSecondaryTemplate extends StatelessWidget {
  /// 构造函数
  ManageSecondaryTemplate({
    required this.title,
    required this.value,
    Key? key,
  }) : super(key: key);

  /// 标题
  String title;

  /// 值
  String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        // color: Colors.red,
        height: 46,
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: DSColors.black6,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              value,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
