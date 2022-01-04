import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/loader/loader.dart';

/// 控制器
class BusinessDaliyPosterController extends GetxController
    with BusinessCardService {
  /// 初始化
  BusinessDaliyPosterController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 名片详情数据控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 海报详情
  final _posterUrl = ''.obs;

  ///
  String get posterUrl => _posterUrl.value;

  ///
  set posterUrl(String value) {
    _posterUrl(value);
  }

  /// 当前选择的海报名片
  final _currentPoster = DailyPosterListEntity().obs;

  ///
  DailyPosterListEntity get currentPoster => _currentPoster.value;

  ///
  set currentPoster(DailyPosterListEntity value) {
    _currentPoster(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///
  Future<DSListRequestNetworkResult<DailyPosterListEntity>> getDailyPosterApi(
      int index) async {
    List<DailyPosterListEntity>? _result;
    try {
      _result = await getDailyPoster();
    } catch (error) {
      Logger().debug('getDailyPosterApi', error: error);
    }

    return DSListRequestNetworkResult<DailyPosterListEntity>(
      data: _result,
      noMore: true,
    );
  }

  ///
  void navDetail(DailyPosterListEntity item) {
    _currentPoster(item);
    Get.toNamed<dynamic>(CardPageKeys.dailyPosterDetail);
  }

  /// 获取海报详情
  Future<DSLoaderEvent> getPosterUrl() async {
    try {
      final _wxResult = await getWechatAppId(
        key: 'merchantCode',
        value: _cardDetailController.cardDetails.merchantCode ?? '',
        type: 'wxml',
      );
      final _posterResult = await getDailyPosterDetail(
        code: _currentPoster.value.code ?? '',
        userId: _userController.userId ?? '',
        merchantCode: _cardDetailController.cardDetails.merchantCode ?? '',
        page: _wxResult?.appId != null
            ? 'pages/index/index'
            : 'pages/transfer/index',
        appId: _wxResult?.appId ?? IndustryConstant.wxMinAppIdZCRS,
        workId: _cardDetailController.cardDetails.clerkId ?? '',
        key: _wxResult?.appId != null ? 'merchantHome' : 'businessCardDetail',
      );
      if (_posterResult != null && _posterResult.url != null) {
        _posterUrl(_posterResult.url);
      }
    } catch (error) {
      Logger().debug('getPosterUrl', error: error);
    }

    return const DSLoaderEvent.done();
  }

  /// 分享
  void shareDetailPost() {
    Share.shareImage(
      types: [ShareTypes.wechat, ShareTypes.moments],
      imageUrl: posterUrl,
    );
  }
}
