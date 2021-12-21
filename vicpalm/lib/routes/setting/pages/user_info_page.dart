import 'dart:math';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/commons/user_info_util.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 用户信息
@GetXRouteGetPage(
  name: SettingPageKeys.settingUserInfo,
  binding: SettingBinding,
  middlewares: [
    MustSignIn,
  ],
)
class SettingUserInfoPage extends StatefulWidget {
  /// 构造
  const SettingUserInfoPage({Key? key}) : super(key: key);

  @override
  _SettingUserInfoPageState createState() => _SettingUserInfoPageState();
}

class _SettingUserInfoPageState extends State<SettingUserInfoPage> {
  /// 设置控制器
  final controller = Get.find<SettingController>();

  /// 阿里云上传控制器
  AliyunOssUploadController? uploadController;

  /// 选中的照片
  AssetEntity? asset;

  /// 选中的照片文件
  File? assetFile;

  String? _editSex;

  DateTime? _editBirthday;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '基本信息'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Obx(() {
              final _userInfo = controller.userController.userInfo;
              final _headImage = _userInfo.headimg;
              final _nickname = _userInfo.nickname;
              final _sex = _editSex?.sexString ?? _userInfo.sexString;
              final _birthday =
                  _editBirthday?.birthdayString ?? _userInfo.birthdayString;

              Widget? _imageWidget;
              if (asset == null) {
                if (_headImage != null) {
                  _imageWidget = DSImage.network(
                    _headImage,
                    width: 48,
                    height: 48,
                    fit: BoxFit.fill,
                  );
                }
              } else {
                _imageWidget = DSImage.file(
                  assetFile!,
                  width: 48,
                  height: 48,
                  fit: BoxFit.fill,
                );
              }
              return DSCellGroup(
                children: [
                  DSCell(
                    title: '头像',
                    arrowDirection: DSCellArrowDirection.right,
                    valueWidget: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          clipBehavior: Clip.hardEdge,
                          child: _imageWidget,
                        ),
                      ],
                    ),
                    onPress: _selectImage,
                  ),
                  DSCell(
                    title: '昵称',
                    value: _nickname,
                    arrowDirection: DSCellArrowDirection.right,
                    onPress: _gotoEditNickname,
                  ),
                  DSCell(
                    title: '性别',
                    value: _sex,
                    arrowDirection: DSCellArrowDirection.right,
                    onPress: _selectSex,
                  ),
                  DSCell(
                    title: '生日',
                    value: _birthday,
                    arrowDirection: DSCellArrowDirection.right,
                    onPress: _selectBirthday,
                  ),
                  DSCell(
                    title: '个人简介',
                    labelWidget: Container(
                      height: 150,
                      margin: const EdgeInsets.only(top: 12),
                      decoration: BoxDecoration(
                          color: context.color_bg,
                          borderRadius: BorderRadius.circular(8)),
                      clipBehavior: Clip.hardEdge,
                      child: AutoHideKeyboard.single(
                        child: TextField(
                          controller: controller.editUserIntroTextController,
                          maxLines: 10,
                          style: context.t15,
                          maxLength: 50,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(12),
                            counterText: '',
                            hintText: '编辑个人简介',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: context.color_bg),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: context.color_bg),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide:
                                  BorderSide(color: context.color_primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: DSButton(
                text: '保存',
                type: DSButtonType.primary,
                size: DSButtonSize.large,
                mainAxisSize: MainAxisSize.max,
                onPress: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectImage() async {
    final _assets = await showAliyunOssUploaderActionSheet(
      pickAssetsProps: const AliyunOssUploaderPickAssetsProps(
        maxAssets: 1,
        requestType: RequestType.image,
      ),
      pickFromCameraProps: const AliyunOssUploaderPickFromCameraProps(),
    );
    if (_assets.isNotEmpty) {
      final _asset = _assets.first;
      final _file = await _asset.originFile;
      if (_file != null) {
        setState(() {
          asset = _asset;
          assetFile = _file;
        });

        AliyunOssUploadItem _uploadItem = AliyunOssUploadItem(
          bucketName: Get.find<AppController>().ossSts.bucket ?? '',
          objectKey: 'merchant/shortVideo',
          personKey: controller.userController.userId,
          path: assetFile!.path,
        );
        uploadController ??= AliyunOssUploadController();
        DSOverlayFutureFunc? _cancelToast;
        _cancelToast = DSToast.show(
          type: DSToastType.loading,
          textWidget: StreamBuilder<AliyunOssUploadItem>(
            stream: uploadController!.uploadProgressStream,
            builder: (context, snapshot) {
              final _item = snapshot.data;
              final _progress = min<double>(
                  1,
                  _item != null && _item.uploadId == _uploadItem.uploadId
                      ? _item.progress
                      : 0);
              if (_item != null &&
                  (_item.status == AliyunOssUploadStatus.successed ||
                      _item.status == AliyunOssUploadStatus.failed)) {
                _uploadItem = _uploadItem.merge(_item);
                _cancelToast?.call();
                _cancelToast = null;
              }
              return Text(
                '上传${(_progress * 100).toInt().toString()}%',
                style: context.t12.color_white(context),
              );
            },
          ),
          onCloseEnd: () async {
            // 重置上传控制器
            uploadController!.dispose();
            uploadController = AliyunOssUploadController();

            setState(() {});

            if (_uploadItem.status == AliyunOssUploadStatus.successed &&
                _uploadItem.url != null) {
              controller
                  .changeUserProfile(headimg: _uploadItem.url)
                  .then((value) {
                if (value) {
                  setState(() {
                    asset = null;
                    assetFile = null;
                  });
                }
              });
            } else if (_uploadItem.status == AliyunOssUploadStatus.failed) {
              DSToast.show(text: '上传失败');
            }
          },
        );
        // 清除并添加一个
        uploadController!.assign(_uploadItem);
        return;
      }
    }
    DSToast.show(text: '选择失败');
  }

  void _gotoEditNickname() {
    Get.toNamed<void>(SettingPageKeys.settingEditUserNickname);
  }

  void _selectSex() {
    DSActionSheet.show(
      actions: const [
        DSActionSheetItem(name: '男'),
        DSActionSheetItem(name: '女'),
      ],
      cancelText: "取消",
      onSelect: (item, index) {
        setState(() {
          _editSex = index == 0 ? 'male' : 'female';
        });
      },
    );
  }

  void _selectBirthday() {
    final _userInfo = controller.userController.userInfo;
    DSDatetimePicker.show(
      minDate: DateTime(1900),
      maxDate: DateTime(DateTime.now().year, 12, 31, 23, 59, 59),
      defaultDate: _editBirthday ?? _userInfo.birthdayDateTime,
      visibleItemCount: 6,
      type: DSDatetimePickerType.date,
      onConfirm: (value) {
        setState(() {
          _editBirthday = value;
        });
      },
    );
  }

  void _save() {
    controller.changeUserProfile(
      sex: _editSex,
      birthday: _editBirthday?.birthdayString,
      validIntro: true,
    );
  }
}
