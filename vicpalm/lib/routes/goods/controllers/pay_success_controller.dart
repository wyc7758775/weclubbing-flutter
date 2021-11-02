import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/pay_success_service.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

/// 控制器
class PaySuccessController extends GetxController with PaySuccessService {
  /// 构造
  PaySuccessController();

  ///  举荐企业
  final _merchant = CompanyInfoMerchant().obs;

  ///  举荐企业
  CompanyInfoMerchant get merchant => _merchant.value;

  ///  举荐企业
  set merchant(CompanyInfoMerchant val) {
    _merchant(val);
    _merchant.refresh();
  }

  ///  举荐直播
  final _life = <GetChatroomListResponseData>[].obs;

  ///  举荐直播
  List<GetChatroomListResponseData> get life => _life;

  ///  举荐直播
  set life(List<GetChatroomListResponseData> val) {
    _life.clear();
    _life.addAll(val);
  }

  ///  初始化
  @override
  void onInit() async {
    super.onInit();
    merchant = await guessMerchant();
    life = await guessLive();
  }

  /// 获取直播列表
  Future<DSListRequestNetworkResult<GetChatroomListResponseData>>
      getChatroomListByPageIndex(int pageIndex) async {
    return DSListRequestNetworkResult<GetChatroomListResponseData>(
      noMore: true,
      data: life,
    );
  }
}
