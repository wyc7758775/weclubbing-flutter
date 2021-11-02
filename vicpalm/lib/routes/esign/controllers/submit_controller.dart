import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/services/service.dart';

/// 控制器
class SubmitController extends GetxController with EsignService {
  /// 构造
  SubmitController();

  /// 身份证正面
  final front = "".obs;

  /// 身份证背面
  final back = "".obs;

  /// 身份证号码
  final idCardNum = "".obs;

  /// 身份证姓名
  final idCardName = "".obs;

  /// 身份证地址
  final idCardAddr = "".obs;

  /// 手机号码
  final phone = "".obs;

  /// 邀请码
  final inviteCode = "".obs;

  /// 协议类型 个人/企业
  final idType = EsignConstantsKeys.person.obs;

  /// 统一社会信用代码/工商注册号
  final storeIdNumber = "".obs;
  /// 企业地址
  final storeAddr = "".obs;
  /// 企业名称
  final storeName = "".obs;
  /// 营业执照
  final license = "".obs;
  /// 银行卡开户行
  final bankName = "".obs;
  /// 银行卡号
  final bankCardNumber = "".obs;
  /// 银行卡开户名
  final bankOpenName = "".obs;
  /// 电子邮箱
  final email = "".obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  void init() {
  }

  /// 获取个人/企业签署信息
  void getSignInfo({
    required int signIde,
    required String fileId,
  }) async {
    if (signIde == EsignConstantsKeys.person) {
      final _result = await getPersonSignInfo(fileId);
      print("123");
      print(_result);
    }else {
      final _result = await getPersonSignInfo(fileId);
      print("456");
      print(_result);
    }
  }
}
