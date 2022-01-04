import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/basic_input_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/video_basic_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/dashed_decoration.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:dash_painter/dash_decoration.dart';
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

  /// 视频介绍
  Widget videoIntroductionView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
      child: _editCardController.videoBasicPage,
    );
    // return Padding(
    //   padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
    //   child: Column(
    //     children: [
    //       // Container(
    //       //   width: MediaQuery.of(context).size.width - 16 * 2,
    //       //   height: 120,
    //       //   decoration: BoxDecoration(
    //       //     color: DSColors.blue.withOpacity(0.2),
    //       //     borderRadius: BorderRadius.circular(5),
    //       //   ),
    //       //   child: Image.network(
    //       //     CardCommon.imgUrlOne,
    //       //     width: 100,
    //       //     height: 100,
    //       //   ),
    //       // ),
    //       // AliyunOssUploader(
    //       //   controller: _editCardController.controller[0],
    //       //   props: DSUploaderProps(
    //       //     // gutter: 0,
    //       //     columnNum: 1,
    //       //     showUploadWhenMaxCount: false,
    //       //     value: [],
    //       //     maxCount: 1,
    //       //     uploadWidget: imageOrVideoPlaceholderView(type: "video"),
    //       //     gridThemeData: const DSGridThemeData(
    //       //       itemHeight: 100,
    //       //       itemContentSpacer: 10,
    //       //     ),
    //       //   ),
    //       //   onRemove: (value, item) {},
    //       //   onChangeItem: (value, index) {},
    //       // ),
    //       Container(
    //         width: MediaQuery.of(context).size.width,
    //         decoration: BoxDecoration(
    //           color: DSColors.blue.withAlpha(50),
    //           borderRadius: BorderRadius.circular(10),
    //         ),
    //         child: Container(
    //           margin: const EdgeInsets.all(5),
    //           padding: const EdgeInsets.symmetric(
    //             vertical: 10,
    //             horizontal: 10,
    //           ),
    //           decoration: DashDecoration(
    //             pointWidth: 2,
    //             step: 5,
    //             // pointCount: 1,
    //             // color: Colors.white,
    //             radius: const Radius.circular(10),
    //             gradient: const SweepGradient(colors: [
    //               Colors.white,
    //               // Colors.red,
    //               // Colors.yellow,
    //               Colors.white,
    //             ]),
    //           ),
    //           child: Center(
    //             child: SizedBox(
    //               width: 100,
    //               height: 100,
    //               child: DSFilePicker(
    //                 fileType: FileType.video,
    //                 cellWidth: 100,
    //                 addBuilder:
    //                     (BuildContext context, Size size, Function action) {
    //                   return DSTouchable(
    //                     onPress: () {
    //                       action();
    //                     },
    //                     child: imageOrVideoPlaceholderView(type: "video"),
    //                   );
    //                 },
    //                 fileList: _editCardController.videoUrl.isEmpty
    //                     ? []
    //                     : [_editCardController.videoUrl],
    //                 callBack: (value) {
    //                   _editCardController.videoUploadList = value;
    //                   // _editCardController.videoUrl = value[0];
    //                 },
    //               ),
    //             ),
    //           ),
    //         ),
    //       ),
    //
    //       const Padding(
    //         padding: EdgeInsets.symmetric(
    //           vertical: 10,
    //         ),
    //         child: Text(
    //           "视频长度不能小于5秒或者大于5分钟",
    //         ),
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

  /// 预览图
  Widget preview() {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              "视频名片预览图",
              style: TextStyle(
                color: DSColors.color_9E,
              ),
            ),
          ),
          DSImage.asset(
            "assets/images/card/simulation.png",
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
        const SplitLinePage(),
        videoIntroductionView(),
        const SplitLinePage(),
        privateCustomView(),
        const SplitLinePage(),
        preview(),
      ],
    );
  }
}
