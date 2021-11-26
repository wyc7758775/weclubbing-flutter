import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 入驻控制器
class SettleInController extends GetxController with SettleInService {
  /// 初始化
  SettleInController();

  final _quickMapAddressController = Get.put(QuickMapAddressController());

  ///用户控制器
  final _userController = Get.find<UserController>();

  /// 数据列表
  final _data = <FeeItem>[].obs;

  ///资费详情
  final _feedPayInfo = FeePayInfoEntity().obs;

  /// get
  FeePayInfoEntity get feedPayInfo => _feedPayInfo.value;

  final _settleTitle = "企业入驻".obs;

  /// 入驻标题
  String get settleTitle => _settleTitle.value;

  /// get
  List<FeeItem> get data => _data;

  /// set
  set data(List<FeeItem> val) {
    _data.clear();
    _data(val);
  }

  ///
  final _chooseItem = FeeItem().obs;

  /// get
  FeeItem get chooseItem => _chooseItem.value;

  /// set
  set chooseItem(FeeItem val) {
    _chooseItem(val);
    _chooseItem.refresh();
  }

  //////////////////////////////
  ///姓名控制器
  final nickNameController = TextEditingController();

  ///电话控制器
  final phoneController = TextEditingController();

  ///微信控制器
  final wechatController = TextEditingController();

  ///公司名控制器
  final companyController = TextEditingController();

  ///职位名控制器
  final positionController = TextEditingController();

  ///推广员工号
  final promoterController = TextEditingController();

  ///推广员工号
  final ticketCodeController = TextEditingController();

  ///负责人姓名
  final inChargeController = TextEditingController();

  ///负责人电话
  final inChargePhoneController = TextEditingController();

  ///地图控制器
  AMapController? mapController;

  ///企业名称
  final merchantName = "".obs;

  ///企业短名称
  final merchantShortName = "".obs;

  ///企业分类
  final tagList = <String>[].obs;

  ///
  final tagName = "".obs;

  ///入驻烈性
  final checkInType = "".obs;

  ///推广人code
  final promoterCode = "".obs;

  ///优惠券
  final ticketCode = "".obs;

  ///
  final inCharge = "".obs;

  ///
  final inChargePhone = "".obs;

  ///增值服务
  final services = <FeePayInfoServices>[].obs;

  ///增值服务
  final servicesSelected = <FeeItemDefaultSelect>[].obs;

  ///头像
  final headImg = "".obs;

  ///缴费方式
  final selectPayType = "stepOnlineOnce".obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///  初始化
  void init() async {
    data = await getFeeList();

    ///赋值第一个
    if (data.isNotEmpty) {
      chooseSettleIn(data[0]);
    }
  }

  ///选择哪一个
  void chooseSettleIn(FeeItem? item) {
    if (item != null) {
      _chooseItem(item);
      final defaultSelect = item.defaultSelect;

      ///初始化请求一次资费
      final array = <FeePayServicesEntity>[];
      if (defaultSelect != null) {
        servicesSelected.clear();
        servicesSelected.add(defaultSelect);
        final entity = FeePayServicesEntity();
        entity.ticketCode = defaultSelect.ticketCode;
        entity.code = defaultSelect.code;
        array.add(entity);
      }

      ///请求资费
      getFeeInfo(promoterCode.value, ticketCode.value, array);
    }
  }

  ///获取资费,把页面传值传进来
  void getFeeInfo(String? promoterCode, String? ticketCode,
      List<FeePayServicesEntity>? services) async {
    final merchantType = chooseItem.merchantType ?? "";
    final pCode = promoterCode ?? "";
    final tCode = ticketCode ?? "";
    final service = services ?? <FeePayServicesEntity>[];
    final result = getFeePayInfo(merchantType, pCode, tCode, service);
    _feedPayInfo(await result);
    setService(feedPayInfo.services);
  }

  ///
  void setService(List<FeePayInfoServices>? services) {
    ///赋值servicesSelected
    final sers = services ?? <FeePayInfoServices>[];
    final ndefault = <FeeItemDefaultSelect>[];
    if (sers != null) {
      for (var i = 0; i < servicesSelected.length; i++) {
        for (var j = 0; j < sers.length; j++) {
          if (servicesSelected[i].code == sers[j].code) {
            ndefault.add(servicesSelected[i]);
            sers[i].choose = true;
          }
        }
      }
    }
    servicesSelected(ndefault);

    ///把选中的赋值
    feedPayInfo.services = sers;
  }

  ///标题
  void setSettleTitle() {
    String title = "企业入驻";
    final type = chooseItem.merchantType ?? "";
    if (type == SettleTypeKeys.channel || type == SettleTypeKeys.channelPro) {
      title = "品牌入驻";
    } else if (type == SettleTypeKeys.official) {
      title = '公共事务入驻';
    } else if (type == SettleTypeKeys.ultimate) {
      title = '旗舰入驻';
    }
    _settleTitle(title);
  }

  ///普通企业
  bool submitCheck() {
    if (merchantName.value == "") {
      DSToast.show(text: '请填写名称');
      return false;
    }

    if (merchantName.value.length > 20) {
      DSToast.show(text: '企业名称长度超过20个字符');
      return false;
    }

    if (tagList.isEmpty) {
      DSToast.show(text: '请选择经营行业');
      return false;
    }

    if (phoneController.text == "") {
      DSToast.show(text: '请填写联系电话');
      return false;
    }

    if (!checkPhone(phoneController.text)) {
      DSToast.show(text: '联系电话格式错误');
      return false;
    }

    if (inChargeController.text == "") {
      DSToast.show(text: '请填写负责人姓名');
      return false;
    }

    if (inChargePhoneController.text == "") {
      DSToast.show(text: '请填写负责人电话');
      return false;
    }

    if (!checkPhone(inChargePhoneController.text)) {
      DSToast.show(text: '负责人电话格式错误');
      return false;
    }

    if (_quickMapAddressController.lat == 0 &&
        _quickMapAddressController.lng == 0) {
      DSToast.show(text: '请定位地址');
      return false;
    }

    if (_quickMapAddressController.address == "") {
      DSToast.show(text: '请填写详细地址');
      return false;
    }

    return true;
  }

  ///365特殊校验
  bool submitCheck365() {
    if (headImg.value == "") {
      DSToast.show(text: '请上传头像');
      return false;
    }

    if (nickNameController.text == "") {
      DSToast.show(text: '请填写姓名');
      return false;
    }

    if (phoneController.text == "") {
      DSToast.show(text: '请填写电话');
      return false;
    }

    if (phoneController.text == "") {
      DSToast.show(text: '请填写电话');
      return false;
    }

    if (!checkPhone(phoneController.text)) {
      DSToast.show(text: '电话格式错误');
      return false;
    }

    if (companyController.text != "") {
      DSToast.show(text: '请填写公司名称');
      return false;
    }

    if (companyController.text.length > 20) {
      DSToast.show(text: '公司名称长度超过20个字');
      return false;
    }

    if (positionController.text != "") {
      DSToast.show(text: '请填写职位');
      return false;
    }

    if (tagList.isEmpty) {
      DSToast.show(text: '请选择经营行业');
      return false;
    }

    if (_quickMapAddressController.lat == 0 &&
        _quickMapAddressController.lng == 0) {
      DSToast.show(text: '请定位地址');
      return false;
    }

    if (_quickMapAddressController.address == "") {
      DSToast.show(text: '请填写详细地址');
      return false;
    }

    return true;
  }

  ///提交
  void submit() {
    ///增值服务为空，就是没有购买的项目
    if (servicesSelected.isEmpty) {
      DSToast.show(text: '未获取到入驻费用，请重新选择');
      return;
    }

    if (chooseItem.merchantType == SettleTypeKeys.personal365) {
      ///校验365
      if (!submitCheck365()) {
        return;
      }
    } else {
      ///校验普通企业
      if (!submitCheck()) {
        return;
      }
    }

    ///要判断是否有未完成支付订单
    // if (_userController.userInfo.setpInfo != null &&
    //     _userController.userInfo.setpInfo.stepType == SettleTypeKeys.stepOnlineOnce) {
    //
    // }

    if (promoterCode.value == "") {
      DSDialog.show(
          titleText: "提示",
          messageText: "您还未填写邀请码，您确定入驻？",
          onConfirm: () {
            ///先测试
          });
    }
  }

  /// 填写手机是否正确
  bool checkPhone(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '手机号码为空');
      return false;
    } else if (input.length != 11) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
      DSToast.show(text: '手机号码错误');
      return false;
    }
    return true;
  }
}
