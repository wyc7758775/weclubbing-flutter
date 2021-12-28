import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/merchant_step_request.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/step_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 分步支付控制器
class StepInfoController extends GetxController with SettleInService {
  ///
  StepInfoController();

  final _userController = Get.find<UserController>();

  ///
  final _payController = Get.put(PayController());

  ///分步支付信息
  final _stepInfo = StepPayInfoEntity().obs;

  ///
  StepPayInfoEntity get stepInfo => _stepInfo.value;

  set stepInfo(StepPayInfoEntity info) {
    _stepInfo.value = info;
  }

  ///支付步骤
  final _payStepInfoIndex = 0.obs;

  ///
  int get payStepInfoIndex => _payStepInfoIndex.value;
  set payStepInfoIndex(int index) {
    _payStepInfoIndex.value = index;
  }

  ///支付成功步骤
  final _paySuccessStep = 0.obs;

  ///
  int get paySuccessStep => _paySuccessStep.value;
  set paySuccessStep(int index) {
    _paySuccessStep.value = index;
  }

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  ///初始化数据
  void initData() async {
    final result = await merchantPayStepInfo();
    _stepInfo(result);
    _payStepInfoIndex(stepInfo.stepIndex);

    ///判断是否还有需要支付的东西，没有退出；
    final step = stepInfo.step ?? 0;
    if (stepInfo.status == 1 || step == 0) {
      DSDialog.show(
          titleText: "提示",
          cancelText: null,
          clickClose: false,
          messageText: "您已完成缴费步骤，点击确定退出",
          onConfirm: () {
            /// 退出
            Get.until((route) {
              return Get.currentRoute == HomePageKeys.home;
            });
          });
    }
  }

  ///取消支付
  void cancelOrder() async {
    final result = await canCelPayStepInfo();
    if (result) {
      DSToast.show(text: '取消成功');

      ///刷新用户数据
      _userController.getUserInfo();
      _userController.getMerchantInfo();
      Get.until((route) {
        return Get.currentRoute == HomePageKeys.home;
      });
    } else {
      DSToast.show(text: '失败');
    }
  }

  ///支付订单
  void payOrder() async {
    if (stepInfo.stepList != null && stepInfo.stepList!.isNotEmpty) {
      final step = stepInfo.stepList![0];
      if (paySuccessStep == stepInfo.stepIndex) {
        DSToast.show(text: '您已完成该步骤缴费，请等待步骤更新');
        return;
      }
      if (step.status == 1) {
        DSToast.show(text: '您已完成缴费步骤，无需再支付');
        return;
      }
      if (step.code != null) {
        final params = MerchantStepRequest(stepCode: step.code);
        _payController.paySubmit(
            model: params,
            type: BuyType.merchantStep,
            callBack: (value) {
              if (value) {
                ///刷新用户数据
                _userController.getUserInfo();
                _userController.getMerchantInfo();
                _paySuccessStep(stepInfo.stepIndex);

                ///刷新一次数据
                initData();
                DSToast.show(text: '支付成功');
              }
            });
      }
    } else {
      DSToast.show(text: '支付信息错误');
    }
  }
}
