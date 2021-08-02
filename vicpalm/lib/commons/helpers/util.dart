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
}
