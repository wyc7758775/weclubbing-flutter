import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/img_and_video_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/28 17:46
/// 说明: 图片相册
class ImgBasicPage extends StatefulWidget {
  /// 图片相册
  const ImgBasicPage({
    this.title = "图片相册",
    Key? key,
  }) : super(key: key);

  /// 标题
  final String title;

  @override
  _ImgBasicPageState createState() => _ImgBasicPageState();
}

class _ImgBasicPageState extends State<ImgBasicPage>
    with KeepAliveParentDataMixin {
  /// 控制器
  final _editCardController = Get.find<EditCardController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: "图片相册",
        ),
        Text(
          "图片尺寸不能大于5M,最多仅能上传6张 (图片规范)",
          style: context.t13,
        ),
        // Padding(
        //   padding: const EdgeInsets.symmetric(
        //     vertical: 10,
        //   ),
        //   child: DSFilePicker(
        //     fileType: FileType.image,
        //     cellWidth: 100,
        //     max: 6,
        //     addBuilder: (BuildContext context, Size size, Function action) {
        //       return DSTouchable(
        //         onPress: () {
        //           action();
        //         },
        //         child: const ImgAndVideoPage(),
        //       );
        //     },
        //     fileList: _editCardController.albumUrlList.isEmpty
        //         ? []
        //         : _editCardController.albumUrlList,
        //     callBack: (value) {
        //       _editCardController.albumUrlUploadList = value;
        //
        //       final List<String> urlList = [];
        //
        //       for (var element in value) {
        //         if ((element.url ?? "").isNotEmpty && element.state == 0) {
        //           urlList.add(element.url!);
        //         }
        //       }
        //
        //       _editCardController.albumUrlList = urlList;
        //
        //       print('print 10:05: ${_editCardController.albumUrlList}');
        //
        //       // _editCardController.albumUrlList = value;
        //       // print('print 19:45: ${value}');
        //     },
        //   ),
        // ),
        Obx(() {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            child: DSFilePicker(
              fileType: FileType.image,
              cellWidth: 100,
              max: 6,
              addBuilder: (BuildContext context, Size size, Function action) {
                return DSTouchable(
                  onPress: () {
                    action();
                  },
                  child: const ImgAndVideoPage(),
                );
              },
              fileList: _editCardController.albumUrlList.isEmpty
                  ? []
                  : _editCardController.albumUrlList,
              callBack: (value) {
                _editCardController.albumUrlUploadList = value;

                final List<String> urlList = [];

                for (var element in value) {
                  if ((element.url ?? "").isNotEmpty && element.state == 0) {
                    urlList.add(element.url!);
                  }
                }

                if (_editCardController.albumUrlList.length != urlList.length) {
                  _editCardController.albumUrlList = urlList;
                }

                print('print 10:05: ${_editCardController.albumUrlList}');

                // _editCardController.albumUrlList = value;
                // print('print 19:45: ${value}');
              },
              delBack: (index, path) {
                _editCardController.albumUrlList.remove(path);
                _editCardController.albumUrlUploadList.removeAt(index);
              },
            ),
          );
        }),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void detach() {}

  @override
  bool get keptAlive => true;
}
