import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/repositories/pay_repository.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 数据层服务
mixin PayService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 请求
  final _payRepository = PayRepository();

  /// 使用账号密码登录
  Future<bool> getPreCodes(
      // 用户名
      String username,
      // 密码
      String password,
      // 登录方式(mobile)
      {String loginType = 'mobile'}) async {
    try {
      // 登录请求
      final cancel = DSToast.show(type: DSToastType.loading, text: '加载中');

      final _data = await _payRepository.getPreCodes();

      await cancel();
      // 有效判断
      if (_data.isDataValid) {
        if (!Get.isRegistered<PayController>()) {
          Logger().debug('signInWithUsernameAndPassword find PayController');
          return false;
        }
        // 缓存
        //_data.toCache(cacheKey: SignCacheKeys.signInCacheKey);
        //DSToast.show(text: '登录成功');
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getPreCodes',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 商品支付
  Future<bool> payProductOrder(
    // 用户名
    String orderCode,
    // 密码
    String password,
    // 登录方式(mobile)
    String deductBalance,
    // 支付类型
    String frpCode,
  ) async {
    try {
      // 登录请求
      final cancel = DSToast.show(type: DSToastType.loading, text: '加载中');

      final _data = await _payRepository.payProductOrder(
          orderCode, password, deductBalance, frpCode);

      await cancel();
      // 有效判断
      if (_data.isDataValid) {
        if (!Get.isRegistered<PayController>()) {
          Logger().debug('signInWithUsernameAndPassword find PayController');
          return false;
        }
        // 缓存
        //_data.toCache(cacheKey: SignCacheKeys.signInCacheKey);
        //DSToast.show(text: '登录成功');
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getPreCodes',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
