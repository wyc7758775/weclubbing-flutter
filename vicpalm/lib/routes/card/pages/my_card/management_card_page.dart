import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/3 11:12
/// 说明: 管理名片
class ManagementCardPage extends StatelessWidget {
  /// 构造函数
  const ManagementCardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: MediaQuery.of(context).size.width,
      height: 126,
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Icon(
                Icons.add,
                size: 30,
                color: DSColors.color_9E,
              ),
              DSText(
                data: "请设置您的管理名片",
                style: TextStyle(
                  color: DSColors.color_9E,
                ),
              ),
            ],
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 32,
            // color: Colors.purple,
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.flag_outlined,
                        color: DSColors.color_9E,
                      ),
                      DSText(
                        data: "旗下精英(4)",
                        style: TextStyle(
                          color: DSColors.color_9E,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 16,
                  color: DSColors.color_9E,
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        color: DSColors.color_9E,
                        size: 20,
                      ),
                      DSText(
                        data: "旗下精英",
                        style: TextStyle(
                          color: DSColors.color_9E,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
