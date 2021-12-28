import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_type_select_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormMedia extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// 商品类型选择控制器
  final _goodsTypeSelectController =
      Get.find<GoodsManageTypeSelectController>();

  ///
  GoodsFormMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final cellThemeData = DSCellTheme.of(context);
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s10),
      color: context.color_white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DSCell(
            border: false,
            title: '视频图片',
          ),
          Padding(
            padding: EdgeInsets.zero,
            // EdgeInsets.symmetric(horizontal: cellThemeData.padding ?? 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  GoodsManageCopywriting.goodsMediaText,
                  style: context.t12.color_grey3(context),
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                DSFilePicker(
                  column: 5,
                  max: 1,
                  fileType: FileType.video,
                  fileList: _goodsFormController.videoList,
                  delBack: (index, path) {
                    _goodsFormController.videoList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.videoList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.videoList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder:
                      (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("视频(选填)",
                                style: TextStyle(
                                    color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: context.wbSize.s8,
                ),
                DSFilePicker(
                  column: 5,
                  max: 6,
                  fileType: FileType.image,
                  fileList: _goodsFormController.pictureList,
                  delBack: (index, path) {
                    _goodsFormController.pictureList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.pictureList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.pictureList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder:
                      (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("轮播图",
                                style: TextStyle(
                                    color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                Text(
                  GoodsManageCopywriting.goodsMediaText,
                  style: context.t12.color_grey3(context),
                ),
                SizedBox(
                  height: context.wbSize.s10,
                ),
                DSFilePicker(
                  column: 5,
                  max: 18,
                  fileType: FileType.image,
                  fileList: _goodsFormController.detailPictureList,
                  delBack: (index, path) {
                    _goodsFormController.detailPictureList.removeAt(index);
                  },
                  callBack: (list) async {
                    _goodsFormController.detailPictureList.clear();
                    for (final temp in list) {
                      if (temp.state == 0 && temp.url != null) {
                        _goodsFormController.detailPictureList.add(temp.url!);
                      }
                    }
                  },
                  addBuilder:
                      (BuildContext context, Size size, Function action) {
                    return DSTouchable(
                      onPress: () {
                        action();
                      },
                      child: Container(
                        width: size.width,
                        height: size.height,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                width: 0.5, color: DSColors.borderColor)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 25,
                              color: DSColors.color_E5,
                            ),
                            const SizedBox(height: 6),
                            Text("轮播图",
                                style: TextStyle(
                                    color: DSColors.color_E5, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(
            height: context.wbSize.s10,
          ),
        ],
      ),
    );
  }
}
