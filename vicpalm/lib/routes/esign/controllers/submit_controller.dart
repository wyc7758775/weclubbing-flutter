import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_person_sign_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_store_sign_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'controller.dart';

/// 控制器
class SubmitController extends GetxController with EsignService {
  /// 构造
  SubmitController();

  /// 身份证正面（国徽面）
  final _front = "".obs;

  ///
  set front(String newValue) {
    _front(newValue);
  }

  ///
  String get front => _front.value;

  /// 身份证背面（人像面）
  final _back = "".obs;

  ///
  set back(String newValue) {
    _back(newValue);
  }

  ///
  String get back => _back.value;

  /// 企业证件类型 统一社会信用代码/工商注册号
  final _idType = EsignConstantsKeys.credOrgUscc.obs;

  ///
  set idType(String newValue) {
    _idType(newValue);
  }

  ///
  String get idType => _idType.value;

  /// 营业执照
  final _license = "".obs;

  ///
  set license(String newValue) {
    _license(newValue);
  }

  ///
  String get license => _license.value;

  /// 个人签署数据
  late EsignPersonSignInfoEntity? _personSignInfoData;

  /// 企业签署数据
  late EsignStoreSignInfoEntity? _storeSignInfoData;

  /// 身份证号码
  TextEditingController idCardNumController = TextEditingController();

  /// 身份证姓名
  TextEditingController idCardNameController = TextEditingController();

  /// 身份证地址
  TextEditingController idCardAddrController = TextEditingController();

  /// 手机号码
  TextEditingController phoneController = TextEditingController();

  /// 邀请码
  TextEditingController inviteCodeController = TextEditingController();

  /// 统一社会信用代码/工商注册号
  TextEditingController storeIdNumberController = TextEditingController();

  /// 企业地址
  TextEditingController storeAddrController = TextEditingController();

  /// 企业名称
  TextEditingController storeNameController = TextEditingController();

  /// 银行卡开户行
  TextEditingController bankNameController = TextEditingController();

  /// 银行卡号
  TextEditingController bankCardNumberController = TextEditingController();

  /// 银行卡开户名
  TextEditingController bankOpenNameController = TextEditingController();

  /// 电子邮箱
  TextEditingController emailController = TextEditingController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  void init() {}

  /// 获取个人/企业签署信息
  Future<void> getSignInfo({
    required int signIde,
    required String fileId,
  }) async {
    if (signIde == EsignConstantsKeys.person) {
      final _result = await getPersonSignInfo(fileId);
      _personSignInfoData = _result;
      if (_result != null) {
        if (_result.name != null) idCardNameController.text = _result.name!;
        if (_result.idNumber != null) {
          idCardNumController.text = _result.idNumber!;
        }
        if (_result.mobile != null) phoneController.text = _result.mobile!;
        if (_result.bankName != null) {
          bankNameController.text = _result.bankName!;
        }
        if (_result.bankCardNumber != null) {
          bankCardNumberController.text = _result.bankCardNumber!;
        }
        if (_result.bankOpenName != null) {
          bankOpenNameController.text = _result.bankOpenName!;
        }
        if (_result.email != null) emailController.text = _result.email!;
        if (_result.ideFront != null) front = _result.ideFront!;
        if (_result.ideBack != null) back = _result.ideBack!;
        if (_result.ideAddr != null) {
          idCardAddrController.text = _result.ideAddr!;
        }
      }
    } else {
      final _result = await getStoreSignInfo(fileId);
      _storeSignInfoData = _result;
      if (_result != null) {
        if (_result.name != null) storeNameController.text = _result.name!;
        if (_result.idType != null) {
          idType = _result.idType!;
        }
        if (_result.idNumber != null) {
          storeIdNumberController.text = _result.idNumber!;
        }
        if (_result.orgLegalName != null) {
          idCardNameController.text = _result.orgLegalName!;
        }
        if (_result.orgLegalIdNumber != null) {
          idCardNumController.text = _result.orgLegalIdNumber!;
        }
        if (_result.phone != null) phoneController.text = _result.phone!;
        if (_result.addr != null) storeAddrController.text = _result.addr!;
        if (_result.license != null) license = _result.license!;
        if (_result.ideFront != null) front = _result.ideFront!;
        if (_result.ideBack != null) back = _result.ideBack!;
      }
    }
  }

  /// 提交身份证识别 type:0正面（国徽面）, 1背面（人像面）
  void submitIdCardByImage(int type) async {
    String url = "";
    if (type == 0) {
      url = front;
    } else {
      url = back;
    }
    final result =
        await scanIdCard(url: url, configure: type == 0 ? "back" : "face");
    if (result != null) {
      if (type == 1) {
        if (result.name != null) idCardNameController.text = result.name!;
        if (result.num != null) idCardNumController.text = result.num!;
      }
    } else {
      DSToast.show(text: '身份证识别识别');
    }
  }

  ///检测数据是否填写完整
  bool checkDataCompletion(int signIde, AgreementListItem protocolData) {
    if (signIde == EsignConstantsKeys.company) {
      if (storeNameController.text.isEmpty) {
        DSToast.show(text: "请填写企业名称");
        return false;
      }
      if (storeIdNumberController.text.isEmpty) {
        String str = '';
        if (idType == EsignConstantsKeys.credOrgUscc) {
          str = '请填写统一社会信用代码';
        } else {
          str = '请填写工商注册号';
        }
        DSToast.show(text: str);
        return false;
      }
    }
    if (signIde == EsignConstantsKeys.company &&
        storeAddrController.text.isEmpty) {
      DSToast.show(text: "请填写企业地址");
      return false;
    }
    //身份证模块检测
    if (idCardNameController.text.isEmpty) {
      String str = '';
      if (signIde == EsignConstantsKeys.person) {
        str = '请填写姓名';
      } else {
        str = '请填写法人姓名';
      }
      DSToast.show(text: str);
      return false;
    }

    if (idCardNumController.text.isEmpty) {
      String str = '';
      if (signIde == EsignConstantsKeys.person) {
        str = '请填写身份证号';
      } else {
        str = '请填写法人证件号';
      }
      DSToast.show(text: str);
      return false;
    }
    // 验证身份证号码
    if (!Regular.isIdCard(idCardNumController.text)) {
      DSToast.show(text: "身份证号码格式不合法，请重新填写");
      return false;
    }
    if (signIde == EsignConstantsKeys.person &&
        idCardAddrController.text.isEmpty) {
      DSToast.show(text: "请填写身份证住址");
      return false;
    }
    if (phoneController.text.isEmpty) {
      DSToast.show(text: "请填写手机号");
      return false;
    }
    if (!Regular.isChinaPhoneLegal(phoneController.text)) {
      DSToast.show(text: "手机号格式错误");
      return false;
    }

    //区县正式协议校验银行卡信息
    if (protocolData.type == 'region') {
      if (bankOpenNameController.text.isEmpty) {
        DSToast.show(text: "请填写开户名");
        return false;
      }
      if (bankNameController.text.isEmpty) {
        DSToast.show(text: "请填写开户行");
        return false;
      }
      if (bankCardNumberController.text.isEmpty) {
        DSToast.show(text: "请填写银行卡号");
        return false;
      }
      if (emailController.text.isEmpty) {
        DSToast.show(text: "请填写电子邮箱");
        return false;
      }
    }

    if (back.isEmpty) {
      DSToast.show(text: "请上传反面照(人像面)");
      return false;
    }
    if (front.isEmpty) {
      DSToast.show(text: "请上传正面照(国徽面)");
      return false;
    }
    if (license.isEmpty && signIde == EsignConstantsKeys.company) {
      DSToast.show(text: "请上传营业执照");
      return false;
    }
    return true;
  }

  ///协议资料提交数据
  Future<bool> submitData(int signIde, AgreementListItem protocolData) async {
    if (checkDataCompletion(signIde, protocolData) == false) {
      return false;
    }

    final _signController = Get.find<SignController>();
    final _userController = Get.find<UserController>();

    /// 控制器
    final agreementListController = Get.find<EsignController>();

    if (!_signController.isSignIn) {
      DSToast.show(text: "用户id为空!");
      return false;
    }

    final Map<String, String> params = <String, String>{};
    params["userId"] = _userController.userInfo.id!;
    params["inviteCode"] = protocolData.inviteCode ?? inviteCodeController.text;
    params["ideFront"] = front;
    params["ideBack"] = back;
    if (protocolData.templateId != null) {
      params["templateId"] = protocolData.templateId!;
    }

    if (protocolData.type == 'region') {
      params["bankName"] = bankNameController.text;
      params["bankCardNumber"] = bankCardNumberController.text;
      params["bankOpenName"] = bankOpenNameController.text;
      params["email"] = emailController.text;
    }
    if (protocolData.type == 'intention' ||
        protocolData.type == 'region' && protocolData.countyCode != null) {
      params["countyCode"] = protocolData.countyCode!;
    }

    if (signIde == EsignConstantsKeys.person) {
      params["name"] = idCardNameController.text;
      params["idNumber"] = idCardNumController.text;
      params["mobile"] = phoneController.text;
      params["ideAddr"] = idCardAddrController.text;
      personProtocolSave(params: params).then((value) {
        if (value) {
          agreementListController.listController.refresh();
          Get.toNamed<dynamic>(EsignPageKeys.underreview);
        }
      });
    } else if (signIde == EsignConstantsKeys.company) {
      params["name"] = storeNameController.text;
      params["idType"] = idType;
      params["idNumber"] = storeIdNumberController.text;
      params["orgLegalName"] = idCardNameController.text;
      params["orgLegalIdNumber"] = idCardNumController.text;
      params["phone"] = phoneController.text;
      params["addr"] = storeAddrController.text;
      params["license"] = license;
      storeProtocolSave(params: params).then((value) {
        if (value) {
          agreementListController.listController.refresh();
          Get.toNamed<dynamic>(EsignPageKeys.underreview);
        }
      });
    }

    return true;
  }
}
