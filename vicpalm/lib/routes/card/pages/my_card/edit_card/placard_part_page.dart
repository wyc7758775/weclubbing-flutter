import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// create by 韦斌 on 2021/7/28 11:24
/// 说明: 海报名片部分item
class PlacardPartPage extends StatefulWidget {
  /// 构造函数
  const PlacardPartPage({Key? key}) : super(key: key);

  @override
  _PlacardPartPageState createState() => _PlacardPartPageState();
}

class _PlacardPartPageState extends State<PlacardPartPage> {
  /// 控制器
  final _placardPartController = Get.put(PlacardPartController());

  /// 图片相册
  Widget pictureAlbumView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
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
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: DSText(data: "图片尺寸不能大于5M,最多仅能上传6张 (图片规范)"),
          ),
        ],
      ),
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
          Obx(() => DSFieldTheme(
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
                  value: _placardPartController.signature,
                  change: (value) {
                    _placardPartController.signature = value;
                  },
                ),
              )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        pictureAlbumView(),
        const SplitLinePage(),
        privateCustomView(),
      ],
    );
  }
}
