import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_form_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/cell/cell.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class GoodsFormMedia extends StatelessWidget {
  /// 表单控制器
  final _goodsFormController = Get.find<GoodsFormController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///
  GoodsFormMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s10),
      color: context.color_white,
      child: Obx(() {
        //判断是否能添加图片
        bool showAddView = true;
        Widget? rightWidget;
        //代理商品且货源不是自己发布
        if ((_goodsFormController.sceneType ==
                    GoodsPublishSceneType.productEventNew ||
                _goodsFormController.sceneType ==
                    GoodsPublishSceneType.eventEdit) &&
            (_goodsFormController.sourceType == "agent" ||
                _goodsFormController.sourceType == "hide") &&
            _goodsFormController.editProductInfo?.store?.userId !=
                _userController.userInfo.id) {
          showAddView = false;
          rightWidget = DSTouchable(
              onPress: () {
                if (_goodsFormController.sceneType ==
                        GoodsPublishSceneType.eventEdit &&
                    _goodsFormController.editGoodsInfo != null) {
                  _goodsFormController.resetMediaUrl(
                      _goodsFormController.editGoodsInfo!.fileJson);
                } else if (_goodsFormController.sceneType ==
                        GoodsPublishSceneType.productEventNew &&
                    _goodsFormController.editProductInfo != null) {
                  _goodsFormController.resetMediaUrl(
                      _goodsFormController.editProductInfo!.fileJson);
                }
              },
              child: Text("还原删除", style: context.t14.color_2e6dff(context)));
        }

        final videoList = _goodsFormController.videoList;
        final pictureList = _goodsFormController.pictureList;
        final detailPictureList = _goodsFormController.detailPictureList;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCell(
              border: false,
              title: '视频图片',
              rightIconWidget: rightWidget,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                  context.wbSize.s12, context.wbSize.s8, context.wbSize.s12, 0),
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
                    fileList: videoList,
                    showAddView: showAddView,
                    delBack: (index, path) {
                      videoList.removeAt(index);
                    },
                    callBack: (list) async {
                      videoList.clear();
                      for (final temp in list) {
                        if (temp.state == 0 && temp.url != null) {
                          videoList.add(temp.url!);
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
                    showAddView: showAddView,
                    fileList: pictureList,
                    delBack: (index, path) {
                      pictureList.removeAt(index);
                    },
                    callBack: (list) async {
                      pictureList.clear();
                      for (final temp in list) {
                        if (temp.state == 0 && temp.url != null) {
                          pictureList.add(temp.url!);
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
                    showAddView: showAddView,
                    fileList: detailPictureList,
                    delBack: (index, path) {
                      detailPictureList.removeAt(index);
                    },
                    callBack: (list) async {
                      detailPictureList.clear();
                      for (final temp in list) {
                        if (temp.state == 0 && temp.url != null) {
                          detailPictureList.add(temp.url!);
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
        );
      }),
    );
  }
}
