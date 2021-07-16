import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/shopping_cart_repository.dart';

///数据服务层
mixin ShoppingCartService {
  ///控制器
  // final _userController = Get.find<UserController>();

  ///网络请求
  final _shoppingCartRepository = ShoppingCartRepository();

  ///获取购物车列表
  Future<bool> getShoppingCartList() async {
    // print('_userController.userInfo.phone${_userController.userInfo.phone}');
    // 用户信息为空  目前暂时写死13687877147
    final ShoppingCartResponse shoppingCartResponse =
        await _shoppingCartRepository.getCartList('13687877147');
    final Map<String, dynamic> map =
        shoppingCartResponse.data![0] as Map<String, dynamic>;
    final Map<String, dynamic> mapEvent = map['event'] as Map<String, dynamic>;
    final Map<String, dynamic> oneShelfMap =
        mapEvent['onshelf'] as Map<String, dynamic>;
    oneShelfMap.length;
    // print('data length： ${shoppingCartResponse.data?.length}');
    // print('map： ${map}');
    // print('mapshapintitle： ${mapshapin['title']}');
    // print('oneshelfMap： ${oneshelfMap}');
    return true;
  }
}
