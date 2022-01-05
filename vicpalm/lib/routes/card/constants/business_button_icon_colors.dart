/// 商务名片主题
class BusinessStyleIds {
  ///
  static String cardSpring01 = 'card_spring_01';

  ///
  static String cardSpring02 = 'card_spring_02 ';

  ///
  static String card000001 = 'card_0000_01';

  ///
  static String card000002 = 'card_0000_02';

  ///
  static String card1225 = 'card_1225';

  ///
  static String card365 = 'card_365';

  ///
  static String cardBlue = 'card_blue';

  ///
  static String cardBlack = 'card_black';

  ///
  static String cardYellow = 'card_yellow';

  ///
  static String cardViolet = 'card_violet';

  ///
  static String cardControl = 'card_control';

  ///
  static String card51 = 'card_51';

  ///
  static String card52 = 'card_52';
}

/// 商务名片icon的底色和主色
class BusinessIconColors {
  ///
  static Map<String, Map<String, int>> colors = {
    BusinessStyleIds.cardSpring01: {
      'bgColor': 0xffff0000,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardSpring02: {
      'bgColor': 0xffe43b1d,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.card000001: {
      'bgColor': 0xff10295E,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.card000002: {
      'bgColor': 0xff19254F,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.card1225: {
      'bgColor': 0xff0C7060,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.card365: {
      'bgColor': 0xff657692,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardBlue: {
      'bgColor': 0xff45A2F4,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardBlack: {
      'bgColor': 0xff3B4045,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardYellow: {
      'bgColor': 0xffDEC38A,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardViolet: {
      'bgColor': 0xff4E77E5,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.cardControl: {
      'bgColor': 0xff3A3F43,
      'iconColor': 0xffF0D5A0,
    },
    BusinessStyleIds.card51: {
      'bgColor': 0xff234D75,
      'iconColor': 0xffffffff,
    },
    BusinessStyleIds.card52: {
      'bgColor': 0xff514141,
      'iconColor': 0xffffffff,
    },
  };

  ///
  static Map<String, int> getColors(String stylesId) {
    return colors[stylesId] ??
        {
          'bgColor': 0xff45A2F4,
          'iconColor': 0xffffffff,
        };
  }
}
