import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/11/11 19:53
/// 说明: 临时名片列表item
class TemporaryCardItem extends StatelessWidget {
  /// 临时名片列表item
  TemporaryCardItem({
    this.headImg,
    this.name,
    this.phone,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 头像
  final String? headImg;

  /// 名字
  final String? name;

  /// 电话
  final String? phone;

  /// 点击事件
  Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: onTap,
      child: Container(
        padding: EdgeInsets.all(DSCommonStyles.spacingSm),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(DSCommonStyles.borderSm),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: DSImage.network(
                headImg ?? "",
                width: 68,
                height: 68,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              width: DSCommonStyles.spacingSm,
            ),
            Expanded(
              child: Container(
                height: 68,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name ?? "",
                            style: TextStyle(
                              fontSize: 15,
                              color: DSColors.black,
                            ),
                          ),
                        ),
                        Container(
                          width: 32,
                          color: Colors.transparent,
                          child: Icon(
                            Icons.more_vert,
                            size: 20,
                            color: DSColors.black,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      phone ?? "",
                      style: TextStyle(
                        fontSize: 12,
                        color: DSColors.black,
                      ),
                    ),
                    Text(
                      "快去邀请对方领取智能名片，入驻掌创人生",
                      style: TextStyle(
                        fontSize: 12,
                        color: DSColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
