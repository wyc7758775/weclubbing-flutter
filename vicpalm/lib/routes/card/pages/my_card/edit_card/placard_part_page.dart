import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/basic_input_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/img_basic_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// create by 韦斌 on 2021/7/28 11:24
/// 说明: 海报名片部分item
class PlacardPartPage extends StatefulWidget {
  /// 构造函数
  const PlacardPartPage({
    Key? key,
  }) : super(key: key);

  @override
  _PlacardPartPageState createState() => _PlacardPartPageState();
}

class _PlacardPartPageState extends State<PlacardPartPage> {
  /// 控制器
  final _placardPartController = Get.put(PlacardPartController());

  final _editCardController = Get.find<EditCardController>();

  /// 图片或者视频占位视图
  Widget imageOrVideoPlaceholderView({String? type = "image"}) {
    return Container(
      // width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      // height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.blue,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            type == "image" ? Icons.image_outlined : Icons.video_call_outlined,
            color: Colors.blue,
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            type == "image" ? "图片" : "视频",
            style: const TextStyle(
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  /// 图片相册
  Widget pictureAlbumView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
      child: _editCardController.imageBasePage,
    );
    // return Padding(
    //   padding: const EdgeInsets.symmetric(
    //     horizontal: 16,
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     children: [
    //       // Container(
    //       //   padding: const EdgeInsets.symmetric(
    //       //     vertical: 10,
    //       //   ),
    //       //   width: MediaQuery.of(context).size.width,
    //       //   child: Wrap(
    //       //     runSpacing: 16,
    //       //     alignment: WrapAlignment.spaceBetween,
    //       //     children: List.generate(6, (index) {
    //       //       return Image.network(
    //       //         CardCommon.imgUrlOne,
    //       //         width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
    //       //         height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
    //       //         fit: BoxFit.cover,
    //       //       );
    //       //     }).toList(),
    //       //   ),
    //       // ),
    //       // AliyunOssUploader(
    //       //   controller: _editCardController.controller[1],
    //       //   props: DSUploaderProps(
    //       //     // gutter: 0,
    //       //     columnNum: 3,
    //       //     showUploadWhenMaxCount: false,
    //       //     value: [],
    //       //     maxCount: 6,
    //       //     uploadWidget: imageOrVideoPlaceholderView(),
    //       //     gridThemeData: const DSGridThemeData(
    //       //       itemHeight: 100,
    //       //       itemContentSpacer: 10,
    //       //     ),
    //       //   ),
    //       //   onRemove: (value, item) {},
    //       //   onChangeItem: (value, index) {},
    //       // ),
    //       Padding(
    //         padding: const EdgeInsets.symmetric(
    //           vertical: 10,
    //         ),
    //         child: DSFilePicker(
    //           fileType: FileType.image,
    //           cellWidth: 100,
    //           max: 6,
    //           addBuilder: (BuildContext context, Size size, Function action) {
    //             return DSTouchable(
    //               onPress: () {
    //                 action();
    //               },
    //               child: imageOrVideoPlaceholderView(),
    //             );
    //           },
    //           fileList: _editCardController.albumUrlList.isEmpty
    //               ? []
    //               : _editCardController.albumUrlList,
    //           callBack: (value) {
    //             _editCardController.albumUrlUploadList = value;
    //             // _editCardController.albumUrlList = value;
    //             // print('print 19:45: ${value}');
    //           },
    //         ),
    //       ),
    //       const Padding(
    //         padding: EdgeInsets.symmetric(vertical: 10),
    //         child: Text("图片尺寸不能大于5M,最多仅能上传6张 (图片规范)"),
    //       ),
    //     ],
    //   ),
    // );
  }

  /// 私人定制
  Widget privateCustomView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(text: "私人定制"),
          BasicInputPage(
            hintText: "请输入个性签名...",
            controller: _editCardController.blessingInput,
          ),
          SizedBox(
            height: DSCommonStyles.spacingSm,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SplitLinePage(),
        pictureAlbumView(),
        const SplitLinePage(),
        privateCustomView(),
      ],
    );
  }
}
