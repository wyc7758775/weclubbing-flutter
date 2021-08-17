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

  /// fen2yuan
  static String getPriceInFen2yuan(String paramsPrice) {
    final double tempPrice = double.parse(paramsPrice);
    final double filtterYuan = tempPrice / 100;
    final String finalyPrice = filtterRadixPoint(filtterYuan).toString();

    return finalyPrice;
  }

  /// 删除掉转化后的小数点
  static int filtterRadixPoint(double p) {
    return p.truncate();
  }

  /// 倒计时，精确到秒; params为时间戳,13位
  static String getEndTimeText(int endTime, {int? nowTime}) {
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

    return '$days:$hours:$minutes:$seconds';
  }

  /// 数字没有超过两位数在前面默认加一个0
  static String filterSinpleNum(double? number) {
    if (number!.floor().toString().length < 2) {
      final tempNumber = number.floor();
      return '0$tempNumber';
    }

    return number.floor().toString();
  }
}
