import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// create by 韦斌 on 2021/7/28 11:21
/// 说明: 商务名片部分item
class BusinessPartPage extends StatefulWidget {
  /// 构造函数
  const BusinessPartPage({Key? key}) : super(key: key);

  @override
  _BusinessPartPageState createState() => _BusinessPartPageState();
}

class _BusinessPartPageState extends State<BusinessPartPage> {
  /// 语音介绍
  Widget voiceIntroductionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "语音介绍",
          ),
          Row(
            children: [
              Image.network(
                CardCommon.imgUrlOne,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: DSBubble(
                  arrow: DSBubbleArrow.leftCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                      right: 50,
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.rss_feed,
                          size: 20,
                        ),
                        DSText(data: '20'),
                      ],
                    ),
                  ),
                ),
              ),
              DSText(
                data: "重新录音",
                style: TextStyle(
                  color: DSColors.blue,
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 20),
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: Colors.grey,
          ),
          // titleView(text: "个性签名"),
          // DSFieldTheme(
          //   data: DSFieldThemeData(
          //     areaColor: Colors.red,
          //     // areaPadding: 0,
          //     paddingHorizontal: 0,
          //   ),
          //   child: DSField(
          //     hint: "请输入个性签名...",
          //     type: DSFieldType.area,
          //     maxLength: 100,
          //     showMax: true,
          //   ),
          // ),
        ],
      ),
    );
  }

  /// 个性签名
  Widget signatureView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "个性签名",
          ),
          DSFieldTheme(
            data: DSFieldThemeData(
              // areaColor: Colors.orangeAccent,
              // areaPadding: 0,
              paddingHorizontal: 0,
              // paddingVertical: 0,
            ),
            child: DSField(
              hint: "请输入个性签名...",
              type: DSFieldType.area,
              maxLength: 40,
              showMax: true,
            ),
          ),
        ],
      ),
    );
  }

  /// 视频介绍
  Widget videoIntroductionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "视频介绍",
          ),
          const DSText(data: "视频长度不能小于5秒或者大于5分钟"),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            child: Image.network(
              CardCommon.imgUrlOne,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          DSFieldTheme(
            data: DSFieldThemeData(
              // areaColor: Colors.orangeAccent,
              // areaPadding: 0,
              paddingHorizontal: 0,
              // paddingVertical: 0,
            ),
            child: DSField(
              hint: "请输入视频...",
              type: DSFieldType.area,
              maxLength: 100,
              showMax: true,
            ),
          )
        ],
      ),
    );
  }

  /// 图片相册
  Widget pictureAlbumView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "图片相册",
          ),
          const DSText(data: "图片尺寸不能大于5M,最多仅能上传6张 (图片规范)"),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            width: MediaQuery.of(context).size.width,
            child: Wrap(
              runSpacing: 16,
              alignment: WrapAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return Image.network(
                  CardCommon.imgUrlOne,
                  width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                  height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                  fit: BoxFit.cover,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SplitLinePage(),
        voiceIntroductionView(),
        signatureView(),
        const SplitLinePage(),
        videoIntroductionView(),
        const SplitLinePage(),
        pictureAlbumView(),
      ],
    );
  }
}
