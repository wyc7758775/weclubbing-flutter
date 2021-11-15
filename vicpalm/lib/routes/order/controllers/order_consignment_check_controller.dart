import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';

/// 商家 发货和核销
class OrderConsignmentCheck extends GetxController with OrderMakeService {
  ///
  OrderConsignmentCheck();

  /// 标题
  final _title = '发货'.obs;

  ///
  String get title => _title.value;

  ///
  set title(String value) {
    _title(value);
  }

  /// 副标题
  final _labelTitle = '物流单号'.obs;

  ///
  String get labelTitle => _labelTitle.value;

  ///
  set labelTitle(String value) {
    _labelTitle(value);
  }

  /// 按钮文本
  final _buttonText = '发布新建'.obs;

  ///
  String get buttonText => _buttonText.value;

  ///
  set buttonText(String value) {
    _buttonText(value);
  }

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments['key'] == OrderConsignmentPageType.consignment) {
      _title('发货');
      _labelTitle('物流单号');
      _buttonText('发布新建');
    } else if (Get.arguments['key'] == OrderConsignmentPageType.checkQr) {
      _title('券码');
      _labelTitle('核销券码');
      _buttonText('提交确认');
    }
  }
}
