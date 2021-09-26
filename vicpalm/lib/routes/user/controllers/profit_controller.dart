import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/personal_cert.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/profit_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class ProfitController extends GetxController with UserService, ProfitService {
  /// 构造
  ProfitController();

  /// 用户认证状态
  final userIdState = PersonalCert().obs;

  /// 我的收益实体
  final _settlementEntity = SettlementEntity().obs;

  /// 提现总计
  final _withdrawalSum = "0".obs;

  /// 提现总计
  String get withdrawalSum => _withdrawalSum.value;

  /// 提现总计
  set withdrawalSum(String value) {
    _withdrawalSum(value);
  }

  /// 我的收益实体
  SettlementEntity get settlementEntity => _settlementEntity.value;

  /// 我的收益实体
  set settlementEntity(SettlementEntity settlementEntity) {
    _settlementEntity(settlementEntity);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    // ///用户收益金额 银行卡数量
    // getUserMoney();

    // /// 收支记录列表  参数为item下标 有子选项的要传子选项的下标
    // getIncomeAndPay(typeIndex: 4, secondTypeIndex: 3);

    // /// 收支记录列表统计  参数为item下标 有子选项的要传子选项的下标
    // 返回map  {"income":252438,"pay":351500,"refund":0} 收入 支出 退款
    // getSum(typeIndex: 0);

    /// 获取提现总计
    // getWithdrawalSum();

    /// 获取认证状态
    // getUserIDState();

    // /// 结算提现页列表
    // getSettlementList(
    //   index: 1,
    //   limit: 20,
    //   mode: 'order',
    //   type: 'type_income',
    //   waitingStatus: true,
    // );
    // ///{"totalAmount":10112738,"serviceAmount":50173,"taxAmount":0,"idCardOk":true,"licenseOk":true,"packageAmount":4997338}
    // /// 结算提现页最下方总计  可提现金额数据   账户提现数据
    // getUserPayAllSum();
    // /// 提现记录列表  传参：时间格式如下 不传查全部
    // getBillList('1', '10',
    //     startTime: '2021-04-01 00:00:00', endTime: '2021-04-22 23:59:59');
    // /// 提现总计
    // getUserBilloutSum();

    // /// 获取用户默认银行卡  实体DefaultBankCard   6216602600003531212
    // getDefaultBankcard();
    // /// 获取认证状态    data -states 1 审核中   2已认证   其他状态未知
    // getUserCert();
    // /// 用户提现参数是银行卡ID！！！！！不是卡号
    // userPayAll('430');

    /// 提交身份认证
    // saveCert(
    //   name: '韦全蛋',
    //   url: '123456789012345678',
    //   urls: [
    //     CardCommon.longImage,
    //     CardCommon.squareImage,
    //   ],
    //   validST: '2016-10-21',
    //   validET: '2026-10-21',
    // );
    // saveCert(
    //   name: '韦全蛋',
    //   url: '123456789012345678',
    //   urls: [
    //     CardCommon.longImage,
    //     CardCommon.squareImage,
    //   ],
    //   validST: '2016-10-21',
    //   validET: '2026-10-21',
    // );
    //

    // 银行卡识别
    // scanBankcard(url: "");
    // 身份证识别 configure 正面（人像面）传0或者不传  背面（国徽面）传1
    // scanIdCard(
    //     url: 'https://oss.vicpalm.com/upload/merchant/bank/2021/09/02/11/15/00/20060_6YAsce.jpg',configure: 0);
  }

  /// 结算提现列表
  Future<UnExamineInfo> getSettlementByPage(
      {required int pageIndex, required String type}) async {
    return getSettlementList(
      index: 1,
      limit: 20,
      mode: type == "merchant" ? type : 'order',
      type: 'type_income',
      waitingStatus: true,
    );
  }

  /// 获取用户收益金额
  Future<void> getUserMoney() async {
    final _result = await getSettlementSum();
    // final _result = await HttpControl.getInstance()
    //     .get<SettlementEntity>("/remote/settlement/sum");
    _settlementEntity(_result);
  }

  /// 获取未审核金额数据,type = 0：收益未审核，2：推广收益未审核
  Future<UnExamineInfo> getUnExamineData(int pageIndex, int type) async {
    final unExamineInfo = await getUnreviewedList(pageIndex, type);
    return unExamineInfo;
  }

  /// 获取未到账金额数据
  Future<List<UnArrivalInfo>> getUnArrivalData(int pageIndex) async {
    /// 未到账金额列表
    final list =
        await getOutstandingOrderList(((pageIndex - 1) * 10).toString(), '10');
    return list;
  }

  /// 获取收支记录
  Future<UnExamineInfo> getIncomeExpensesRecords({
    required int type,
    int? second,
    required int pageIndex,
    String? startTime,
    String? endTime,
  }) async {
    return getIncomeAndPay(
        index: pageIndex,
        typeIndex: type,
        secondTypeIndex: second,
        startTime: startTime,
        endTime: endTime);
  }

  /// 获取提现记录
  Future<BillOutsResponse> getWithdrawalRecords(
      {String? startTime, String? endTime, required int pageIndex}) async {
    final temp = await getBillList(pageIndex.toString(), '10',
        startTime: startTime, endTime: endTime);

    return temp;
  }

  /// 获取提现总计
  void getWithdrawalSum() {
    getUserBilloutSum().then((value) {
      withdrawalSum = value;
    });
  }

  /// 结算提现页总计
  Future<UserPayAllSum> getUserPayAllSumForSettlement({String? mode}) {
    return getUserPayAllSum(mode: mode == "merchant" ? "merchant" : "order");
  }

  /// 结算提交
  Future<bool> withdrawalSubmit({required String cardId, String? mode}) async {
    late ApiClientResult result;

    if (mode == null) {
      result = await userPayAll(cardId);
    } else {
      result = await merchantPayAll(
        cardId,
      );
    }
    if (!result.success) {
      DSToast.show(text: result.message);
    }
    return result.success;
  }

  /// 获取用户当前身份认证状态
  Future<void> getUserIDState() async {
    // final _result = await HttpControl.getInstance().get<PersonalCert>(
    //     "/remote/personal/cert/find",
    //     data: {"type": "idCard"});
    final _result = await getUserCert();
    userIdState(_result);
  }

  /// 获取收支记录总计
  Future<Map> getIncomeExpensesRecordsSum({
    required int type,
    int? second,
    String? startTime,
    String? endTime,
  }) async {
    return getSum(
        typeIndex: type,
        secondTypeIndex: type == 0 || type == 4 ? null : second,
        startTime: startTime,
        endTime: endTime);
  }

  /// 提交身份认证
  Future<bool> submitIdConfirm(
      {required String name,
      required String url,
      required List<String> urls,
      required String validST,
      required String validET}) async {
    final result = await saveCert(
      name: name,
      url: url,
      urls: urls,
      validST: validST,
      validET: validET,
    );
    if (result.success) {
      return true;
    } else {
      DSToast.show(text: result.message);
    }
    return false;
  }

  /// 提交身份证识别
  Future<IdCardInfo?> getIdMsgByImage(String url, int configure) async {
    // configure 正面（人像面）传0或者不传  背面（国徽面）传1
    final result = await scanIdCard(url: url, configure: configure);
    if (result.result) {
      return result.data!;
    } else {
      DSToast.show(text: result.message);
      return IdCardInfo();
    }

    // final result = await HttpControl.getInstance().get<IdCardInfo>(
    //     "/remote/aliyun/scanIdcard",
    //     data: {"imageUrl": url, "configure": configure == 0 ? "face" : "back"});
    // return result;
  }
}
