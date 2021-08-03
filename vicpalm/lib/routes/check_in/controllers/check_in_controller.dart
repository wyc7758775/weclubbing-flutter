import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/services/check_in_service.dart';

/// 控制器
class CheckInController extends GetxController with CheckInService {
  /// 初始化
  CheckInController();

  /// 入驻类型下标
  final _currentIndex = 0.obs;

  /// 设置下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  int get currentIndex => _currentIndex.value;

  /// 初始化
  void init() {
    getCheckInFeeList();
    getServiceList();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }


}