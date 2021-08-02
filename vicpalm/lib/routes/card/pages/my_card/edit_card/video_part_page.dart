import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// create by 韦斌 on 2021/7/28 11:25
/// 说明: 视频名片
class VideoPartPage extends StatefulWidget {
  /// 构造函数
  const VideoPartPage({Key? key}) : super(key: key);

  @override
  _VideoPartPageState createState() => _VideoPartPageState();
}

class _VideoPartPageState extends State<VideoPartPage> {
  /// 控制器
  final _videoPartController = Get.put(VideoPartController());

  /// 视频介绍
  Widget videoIntroductionView() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width - 16 * 2,
          height: 120,
          decoration: BoxDecoration(
            color: DSColors.blue.withOpacity(0.2),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Image.network(
            CardCommon.imgUrlOne,
            width: 100,
            height: 100,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(
            vertical: 10,
          ),
          child: DSText(
            data: "视频长度不能小于5秒或者大于5分钟",
          ),
        ),
      ],
    );
  }

  /// 私人定制
  Widget privateCustomView() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(text: "私人定制"),
          Obx(
            () => DSFieldTheme(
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
                value: _videoPartController.privateCustom,
                change: (value) {
                  _videoPartController.privateCustom = value;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 预览图
  Widget preview() {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: DSText(
              data: "视频名片预览图",
              style: TextStyle(
                color: DSColors.color_9E,
              ),
            ),
          ),
          Image.network(
            CardCommon.imgUrlOne,
            width: 100,
            // height: 200,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        videoIntroductionView(),
        const SplitLinePage(),
        privateCustomView(),
        const SplitLinePage(),
        preview(),
      ],
    );
  }
}
