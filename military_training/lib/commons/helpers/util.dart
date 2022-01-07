import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/commons/logger/logger.dart';
import 'package:military_training/routes/app/controllers/app_controller.dart';
import 'package:crypton/crypton.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart' as thumbnail;

/// 时间单位类型
enum DateUnitType {
  ///
  day,

  ///
  hours,

  ///
  minutes,

  ///
  seconds
}

/// util
class Util {
  ///
  static const String squareImage =
      "https://c-ssl.duitang.com/uploads/item/201907/20/20190720113610_hsthz.thumb.1000_0.jpeg";

  ///
  static const String verticalImage =
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/64a437300a65443993b5dbcc0791d81d.jpeg";

  ///
  static const String horizontalImage =
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/f79ec9f48fe842b2bc133100648c2ac4.jpeg";

  /// 单例
  factory Util() {
    _singleton ??= Util._();
    return _singleton!;
  }

  /// 单例
  static Util? _singleton;

  /// 构造
  Util._();

  /// 实体商品囊括的字段
  static const List<String> entityProduct = ['logistics', 'service', 'baking'];

  /// 虚拟商品囊括的字段
  static const List<String> virtualProduct = ['virtual', 'deposit', 'estate'];

  /// 定金商品囊括的字段
  static const List<String> depositProduct = ['deposit'];

  /// 获取当前商品是什么类型的商品 实体/虚拟/定金
  static String getGoodsTypeText(String typeCode) {
    if (entityProduct.contains(typeCode)) {
      return 'EntityProduct';
    } else if (virtualProduct.contains(typeCode)) {
      return 'VirtualProduct';
    } else if (depositProduct.contains(typeCode)) {
      return 'deposit';
    }

    return 'EntityProduct';
  }

  /// fen2yuan
  static String getPriceInFen2yuan(String paramsPrice, {bool sample = false}) {
    final double tempPrice = double.parse(paramsPrice);
    final double filterYuan = tempPrice / 100;
    final String finalPrice = sample
        ? filterRadixPoint(filterYuan).toString()
        : filterZeroPoint(filterYuan);

    return finalPrice;
  }

  /// 删除掉转化后的小数点
  static int filterRadixPoint(double p) {
    return p.truncate();
  }

  /// 小数点后面只有一位需要补全一个0
  static String filterZeroPoint(double num, [int postion = 2]) {
    String tempNum = '0';
    if ((num.toString().length - num.toString().lastIndexOf(".") - 1) <
        postion) {
      tempNum = num.toStringAsFixed(postion)
          .substring(0, num.toString().lastIndexOf(".") + postion + 1)
          .toString();
    } else {
      tempNum = num.toString()
          .substring(0, num.toString().lastIndexOf(".") + postion + 1)
          .toString();
    }
    return tempNum;
  }

  /// 倒计时，精确到秒; params为时间戳,13位
  /// @endTime:截止的时间
  /// @nowTIme:当前时间或者开始时间
  /// @hasUnitType:要返回的时间单位
  static String getEndTimeText(int endTime,
      {int? nowTime, DateUnitType? hasUnitType = DateUnitType.day}) {
    nowTime ??= DateTime.now().millisecondsSinceEpoch;
    // ignore: parameter_assignments
    endTime = endTime.toString().length < 13
        ? int.parse('${endTime.toString()}000')
        : endTime;

    if (nowTime > endTime) return '已结束';

    final int diffTime = endTime - nowTime;

    final double day = diffTime / (24 * 3600 * 1000).floor();
    if (day > 365) {
      return '长期有效';
    }
    // 天数
    final String days = filterSinpleNum(day);
    // 计算小时数
    final leave1 = diffTime % (24 * 3600 * 1000);
    final String hours = filterSinpleNum(leave1 / (3600 * 1000));
    // 计算分钟数
    final leave2 = leave1 % (3600 * 1000);
    final String minutes = filterSinpleNum(leave2 / (60 * 1000));
    // 计算秒数
    final leave3 = leave2 % (60 * 1000);
    final String seconds = filterSinpleNum(leave3 / 1000);

    Map<DateUnitType, String> tempData = {
      DateUnitType.day: '$days:$hours:$minutes:$seconds',
      DateUnitType.hours: '$hours:$minutes:$seconds',
      DateUnitType.minutes: '$minutes:$seconds',
      DateUnitType.seconds: '$seconds',
    };
    return tempData[hasUnitType].toString();
  }

  /// 要显示的的时间类型

  /// 数字没有超过两位数在前面默认加一个0
  static String filterSinpleNum(double? number) {
    if (number!.floor().toString().length < 2) {
      final tempNumber = number.floor();
      return '0$tempNumber';
    }

    return number.floor().toString();
  }

  /// 元 -> 万 -> 百万 -> 千万 -> 亿 以及对应的数字
  static Map<String, String> unitConvert(double watting) {
    final List<String> moneyUnits = ["元", "万元", "亿元", "万亿"];
    const int dividend = 10000;
    double currentNum = watting;
    String currentUnit = moneyUnits[0];

    for (int i = 0; i < 4; i++) {
      currentUnit = moneyUnits[i];

      if (strNumSize(currentNum) < 5) {
        break;
      }

      currentNum = currentNum / dividend;
    }
    final String currentNumString = currentNum.toString();

    List<String> a = currentNumString.split('.');
    final String piToBefore = a[0];
    String piToOver;

    if (a[1].length > 1) {
      piToOver = a[1].substring(0, 2);
    } else {
      piToOver = a[1];
    }

    final String moneyOfYuan = "$piToBefore.$piToOver";
    return {'num': moneyOfYuan, 'unit': currentUnit};
  }

  /// 获取钱的位数
  static int strNumSize(double watting) {
    String filterWatting = watting.toString();
    final int index = filterWatting.indexOf('.');

    if (index != -1) {
      filterWatting = filterWatting.substring(0, index);
    }

    final int length = filterWatting.length;

    return length;
  }

  /// MD5加密
  static String? md5(String password) {
    final _appController = Get.find<AppController>();
    final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    if (rsaPK == null) {
      Logger().debug('signInWithUsernameAndPassword no rsaPK');
      return null;
    }
    // 加密16位字符串以解密salt
    final _key = rsaPK.encrypt(_appController.salt16);
    // rsa加密
    final _password = rsaPK.encrypt(password);
    return _password;
  }

  ///  是图片
  static bool isImage(String url) {
    final f = url.toLowerCase();
    return f.endsWith(".jpg") ||
        f.endsWith(".png") ||
        f.endsWith(".jpeg") ||
        f.endsWith(".bmp");
  }

  ///  是视频
  static bool isVoid(String url) {
    final f = url.toLowerCase();
    return f.endsWith(".mp4") ||
        f.endsWith(".3gp") ||
        f.endsWith(".avi") ||
        f.endsWith(".mpeg") ||
        f.endsWith(".mov") ||
        f.endsWith(".m4v") ||
        f.endsWith(".flv") ||
        f.endsWith(".mp3");
  }

  /// 获取视频的封面
  static String getVideoShotImg(String uri, int? frame) {
    if (uri == '') {
      return '';
    }
    frame ??= 1;
    final int videoImageFrame = frame * 1000;
    return '$uri?x-oss-process=video/snapshot,t_$videoImageFrame,f_jpg,ar_auto';
  }

  /// 获取视频首帧缩略图
  static Future<String?> getThumbnail(String path) async {
    final thumbnailImage = await thumbnail.VideoThumbnail.thumbnailFile(
      video: path,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: thumbnail.ImageFormat.PNG,
      quality: 100,
    );

    return thumbnailImage;
  }
}
