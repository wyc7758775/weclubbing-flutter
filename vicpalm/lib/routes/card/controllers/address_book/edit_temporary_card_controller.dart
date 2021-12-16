import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/temp_clerk_aliyun_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/temporary_card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
enum tempPageType {
  /// 新增
  add,

  /// 编辑
  edit,
}

/// 路参
class EditTemporaryCardProps {
  ///
  EditTemporaryCardProps({
    required this.type,
    this.item,
    this.itemByAliyun,
    this.tempUrl,
  });

  /// 界面类型
  final tempPageType type;

  /// 数据
  final GetTemporaryClerkResponseDataList? item;

  /// 解析名片数据
  final List<TempClerkAliyunCardsinfo>? itemByAliyun;

  /// 临时使用的头像
  final String? tempUrl;
}

/// 控制器
class EditTemporaryCardController extends GetxController
    with AddressBook, UserService, TemporaryCardService {
  /// 初始化
  EditTemporaryCardController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 临时名片控制器
  final _temporaryCardController = Get.find<TemporaryCardController>();

  /// 路由参数
  final props = Get.arguments as EditTemporaryCardProps;

  /// 临时名片信息
  final _itemInfo = GetTemporaryClerkResponseDataList().obs;

  /// 获取临时名片信息
  GetTemporaryClerkResponseDataList get itemInfo => _itemInfo.value;

  /// 设置临时名片信息
  set itemInfo(GetTemporaryClerkResponseDataList value) {
    _itemInfo(value);
  }

  /// 头像
  final _headImg = "".obs;

  /// 获取头像
  String get headImg => _headImg.value;

  /// 设置头像
  set headImg(String value) {
    _headImg(value);
  }

  /// 头像-临时上传列表
  final _headImgOssInfo = FileInfo(state: 0).obs;

  /// 获取头像-临时上传列表
  FileInfo get headImgOssInfo => _headImgOssInfo.value;

  /// 设置头像-临时上传列表
  set headImgOssInfo(FileInfo value) {
    _headImgOssInfo(value);
  }

  /// 输入框控制器，一般用于获取文本、修改文本等
  final TextEditingController addAddrInput = TextEditingController();

  /// 个人信息
  final personalInfo = List.generate(3, (index) => TextEditingController());

  /// 个人信息
  final companyInfo = List.generate(3, (index) => TextEditingController());

  /// 省
  final pname = "".obs;

  /// 市
  final cityname = "".obs;

  /// 区
  final adname = "".obs;

  /// 添加临时名片地址
  final _addAddr = "".obs;

  /// 获取添加临时名片地址
  String get addAddr => _addAddr.value;

  /// 设置添加临时名片地址
  set addAddr(String value) {
    _addAddr(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    initData();
  }

  /// 初始化控制器
  void initData() {
    if (props.item != null && props.type == tempPageType.edit) {
      final item = props.item as GetTemporaryClerkResponseDataList;
      itemInfo = item;
      headImg = item.headimg ?? "";
      personalInfo[0].text = item.name ?? "";
      personalInfo[1].text = item.phone ?? "";
      personalInfo[2].text = item.wx ?? "";
      companyInfo[0].text = item.company ?? "";
      companyInfo[1].text = item.position ?? "";
      companyInfo[2].text = item.addr ?? "";
    } else if (props.itemByAliyun != null && props.type == tempPageType.add) {
      Map<String, String> item = resolvingClerkInfo();
      headImg = item['headimg'] ?? "";
      personalInfo[0].text = item['name'] ?? "";
      personalInfo[1].text = item['phone'] ?? "";
      personalInfo[2].text = item['wx'] ?? "";
      companyInfo[0].text = item['company'] ?? "";
      companyInfo[1].text = item['position'] ?? "";
      companyInfo[2].text = item['addr'] ?? "";
    }
  }

  /// 解析返回的临时名片数据
  Map<String, String> resolvingClerkInfo() {
    final data = props.itemByAliyun;
    String name = '',
        headimg = props.tempUrl ?? '',
        phone = '',
        addr = '',
        company = '',
        position = '',
        wx = '',
        landline = '';

    /// 需要判断是否是中文还是英文的。 优先取中文
    if (data?.first.items != null && data!.first.items!.isNotEmpty) {
      for (var element in data.first.items!) {
        switch (element.desc) {
          case '姓名':
            name = element.content.toString();
            break;
          case '职务/部门':
            position = element.content.toString();
            break;
          case '手机':
            phone = element.content.toString();
            break;
          case '公司':
            company = element.content.toString();
            break;
          case '地址':
            addr = element.content.toString();
            break;
          case '电话':
            landline = element.content.toString();
            break;
          default:
            break;
        }
      }
    }
    return {
      'name': name,
      'headimg': headimg,
      'phone': phone == '' ? landline : phone,
      'wx': wx,
      'company': company,
      'position': position,
      'addr': addr,
    };
  }

  /// 上传图片到oss
  Future<void> createOssStsUploadWithFile(
    List<AssetEntity>? assets, {
    String? type,
  }) async {
    for (final AssetEntity entity in assets!) {
      await entity.originFile.then(
        (value) async {
          AliyunController().upload(
            value!.path,
            AliyunListener(
              onError: (String uploadId, String error) {
                if (uploadId == headImgOssInfo.uploadId) {
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 2,
                  );
                }
              },
              onProgress: (String uploadId, int done, int total) {
                if (uploadId == headImgOssInfo.uploadId) {
                  headImgOssInfo = FileInfo(
                    uploadId: uploadId,
                    state: 1,
                    progress: done.toDouble() / total.toDouble() * 100,
                  );
                }
              },
              onSuccess: (String uploadId, String url, String objectKey) {
                if (uploadId == headImgOssInfo.uploadId) {
                  headImg = url;
                  headImgOssInfo = FileInfo(
                    state: 0,
                    url: url,
                    uploadId: uploadId,
                  );
                }
              },
              onCreate: (String uploadId) {
                headImgOssInfo = FileInfo(uploadId: uploadId, state: 0);
              },
            ),
          );
        },
      );
    }
  }

  /// 验证详细
  void verify({
    required tempPageType type,
  }) {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    if (headImg.isEmpty) {
      DSToast.show(text: "请上传头像");
      return;
    }

    if (personalInfo[0].text.isEmpty) {
      DSToast.show(text: "姓名为空");
      return;
    }
    if (personalInfo[1].text.isEmpty) {
      DSToast.show(text: "电话为空");
      return;
    }

    if (!Regular.isChinaPhoneLegal(personalInfo[1].text)) {
      DSToast.show(text: "手机号码不合法");
      return;
    }

    if (companyInfo[0].text.isEmpty) {
      DSToast.show(text: "公司为空");
      return;
    }
    if (companyInfo[1].text.isEmpty) {
      DSToast.show(text: "职位为空");
      return;
    }

    if (type == tempPageType.edit) {
      updateTemporaryClerks();
    } else if (type == tempPageType.add) {
      addTemporaryClerks();
    }
  }

  /// 编辑临时名片
  Future<void> updateTemporaryClerks() async {
    if (itemInfo.id == null) {
      DSToast.show(text: "临时名片id为空");
      return;
    }

    if (companyInfo[2].text.isEmpty) {
      DSToast.show(text: "公司地址为空");
      return;
    }

    updateTemporaryClerk(
      operatorUserId: _userController.userId!,
      id: itemInfo.id.toString(),
      headimg: headImg,
      name: personalInfo[0].text,
      phone: personalInfo[1].text,
      wx: personalInfo[2].text,
      company: companyInfo[0].text,
      position: companyInfo[1].text,
      addr: companyInfo[2].text,
      loading: true,
    ).then((value) {
      if (value != null) {
        if (value.result) {
          DSToast.show(text: "临时名片编辑成功");
          _temporaryCardController.temporaryClerkController.refresh();
          Get.back<dynamic>(result: value.data);
        } else {
          DSToast.show(text: "临时名片编辑失败");
        }
      }
    });
  }

  /// 添加临时名片
  Future<void> addTemporaryClerks() async {
    if ((_userController.userInfo.merchantCode ?? "").isEmpty) {
      DSToast.show(text: "用户merchantCode为空");
      return;
    }

    final String addrDetail =
        "${pname.value}${cityname.value}${adname.value}$addAddr";
    final String tempAddr = companyInfo[2].text;

    final addr = pname.value.isNotEmpty ? addrDetail : tempAddr;

    if (addr == '') {
      DSToast.show(text: "公司地址不能为空！");
      return;
    }

    addTemporaryClerk(
      operatorUserId: _userController.userId!,
      operatorClerkMerchantCode: _userController.userInfo.merchantCode!,
      headimg: headImg,
      name: personalInfo[0].text,
      phone: personalInfo[1].text,
      wx: personalInfo[2].text,
      company: companyInfo[0].text,
      position: companyInfo[1].text,
      addr: addr,
      loading: true,
    ).then((value) {
      if (value != null) {
        if (value.result) {
          DSToast.show(text: "临时名片新增成功");
          _temporaryCardController.temporaryClerkController.refresh();
          Get.offNamed<dynamic>(
            CardPageKeys.temporaryCardDetails,
            arguments: {
              "item": value.data,
            },
          );
        } else {
          DSToast.show(text: "临时名片新增失败");
        }
      }
    });
  }
}
