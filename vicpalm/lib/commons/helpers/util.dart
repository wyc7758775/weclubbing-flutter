import 'dart:math';

import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/role_texts.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:crypton/crypton.dart';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:decimal/decimal.dart';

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

  /// yuan2fen kg2g
  static String getPriceInYuan2Fen(String paramsPrice,
      {int coefficient = 100}) {
    final double? tempPrice = double.tryParse(paramsPrice);
    if (tempPrice == null) {
      return "";
    }
    final double filterFen = tempPrice * coefficient;
    final String finalPrice = filterRadixPoint(filterFen).toString();

    return finalPrice;
  }

  /// fen2yuan kg2g
  static String getPriceInFen2yuan(String paramsPrice,
      {bool sample = false, int coefficient = 100}) {
    final double? tempPrice = double.tryParse(paramsPrice);
    if (tempPrice == null) {
      return "";
    }
    final String filterYuan = (tempPrice / coefficient).toString();
    if (sample) {
      return Decimal.parse(filterYuan).toString();
    }

    return filterYuan;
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
      DateUnitType.seconds: seconds,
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

  /// 保存图片
  static Future<void> save({required String url}) async {
    final Image image = Image.network(url);
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) async {
        ByteData? byteData =
            await info.image.toByteData(format: ImageByteFormat.png);
        if (byteData != null) {
          dynamic result =
              await ImageGallerySaver.saveImage(byteData.buffer.asUint8List());
          if (result["isSuccess"] as bool) {
            DSToast.show(
              text: '已保存到相册',
            );
          } else {
            DSToast.show(
              text: '保存失败，请检查权限',
            );
          }
        }
      },
    ));
  }

  /// create by 韦斌 on 2021/12/2 19:13
  /// 说明: 获取分享的随机数: 随机数是1 -8 位的随机数，不是固定8位
  static String getBatchShare({required String userId}) {
    final startTimestamp = DateTime.now().millisecondsSinceEpoch; // 时间戳
    final randomNum = Random().nextInt(100000000); // 随机数
    final batchShare = "app_${userId}_${startTimestamp}_$randomNum";

    return batchShare;
  }

  /// 字符串是否包含表情符
  static bool isEmojiCharacter(String str) {
    for (int i = 0; i < str.length; i++) {
      int hs = str.codeUnitAt(i);
      if (0xd800 <= hs && hs <= 0xdbff) {
        if (i + 1 < str.length) {
          int ls = str.codeUnitAt(i + 1);
          int uc = ((hs - 0xd800) * 0x400) + (ls - 0xdc00) + 0x10000;
          if (0x1d000 <= uc && uc <= 0x1f77f) {
            return true;
          }
        }
      } else if (i + 1 < str.length) {
        int ls = str.codeUnitAt(i + 1);
        if (ls == 0x20e3) {
          return true;
        }
      } else {
        if (0x2100 <= hs && hs <= 0x27ff) {
          return true;
        } else if (0x2B05 <= hs && hs <= 0x2b07) {
          return true;
        } else if (0x2934 <= hs && hs <= 0x2935) {
          return true;
        } else if (0x3297 <= hs && hs <= 0x3299) {
          return true;
        } else if (hs == 0xa9 ||
            hs == 0xae ||
            hs == 0x303d ||
            hs == 0x3030 ||
            hs == 0x2b55 ||
            hs == 0x2b1c ||
            hs == 0x2b1b ||
            hs == 0x2b50) {
          return true;
        }
      }
    }
    return false;
  }

  /// 根据当前角色返回对应的名称
  /// todo: 这里的负一，dart可以使用么？
  static String getRoleText(int role) {
    Map<int, String> tempRoleText = {
      2: RoleText.role2,
      1: RoleText.role1,
      0: RoleText.role0,
      -1: RoleText.roleMinusOne,
    };
    return tempRoleText[role] ?? RoleText.roleMinusOne;
  }
}
