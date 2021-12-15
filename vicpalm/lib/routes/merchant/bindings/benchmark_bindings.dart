import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/benchmark_controller.dart';

/// 绑定控制器
class BenchmarkBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BenchmarkController>(() => BenchmarkController());
    Get.lazyPut<CityChooseController>(() => CityChooseController());
  }
}
