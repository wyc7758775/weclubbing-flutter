part of '../weclubbing_helper.dart';

///
extension RegexExtensions on String {
  //
  bool get isEmail =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.email);

  //
  bool get isUrl => RegexPatternHelper.hasMatch(this, RegexPatternHelper.url);

  //
  bool get isHex =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.hexadecimal);

  //
  bool get isVector =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.vector);

  //
  bool get isImage =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.image);

  //
  bool get isAudio =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.audio);

  //
  bool get isVideo =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.video);

  //
  bool get isTxt => RegexPatternHelper.hasMatch(this, RegexPatternHelper.txt);

  //
  bool get isDoc => RegexPatternHelper.hasMatch(this, RegexPatternHelper.doc);

  //
  bool get isExcel =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.excel);

  //
  bool get isPPT => RegexPatternHelper.hasMatch(this, RegexPatternHelper.ppt);

  ///
  bool get isApk => RegexPatternHelper.hasMatch(this, RegexPatternHelper.apk);

  ///
  bool get isPdf => RegexPatternHelper.hasMatch(this, RegexPatternHelper.pdf);

  ///
  bool get isHtml => RegexPatternHelper.hasMatch(this, RegexPatternHelper.html);

  ///
  bool get isBinary =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.binary);

  ///
  bool get isMD5 => RegexPatternHelper.hasMatch(this, RegexPatternHelper.md5);

  ///
  bool get isSHA1 => RegexPatternHelper.hasMatch(this, RegexPatternHelper.sha1);

  ///
  bool get isSHA256 =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.sha256);

  ///
  bool get isSSN => RegexPatternHelper.hasMatch(this, RegexPatternHelper.ssn);

  ///
  bool get isIPV4 => RegexPatternHelper.hasMatch(this, RegexPatternHelper.ipv4);

  ///
  bool get isIPV6 => RegexPatternHelper.hasMatch(this, RegexPatternHelper.ipv6);

  ///
  bool get isISBN => RegexPatternHelper.hasMatch(this, RegexPatternHelper.isbn);

  ///
  bool get isPassport =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passport);

  ///
  bool get isCurrency =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.currency);

  ///
  bool get isNumeric =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.numericOnly);

  ///
  bool get isAlphabet =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.alphabetOnly);

  ///
  bool get isPasswordEasy =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passwordEasy);

  ///
  bool get isPasswordEasyWithspace =>
      RegexPatternHelper.hasMatch(
          this, RegexPatternHelper.passwordEasyAllowedWhitespace);

  ///
  bool get isPasswordNormal1 =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passwordNormal1);

  ///
  bool get isPasswordNormal1Withspace =>
      RegexPatternHelper.hasMatch(
          this, RegexPatternHelper.passwordNormal1AllowedWhitespace);

  ///
  bool get isPasswordNormal2 =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passwordNormal2);

  ///
  bool get isPasswordNormal2Withspace =>
      RegexPatternHelper.hasMatch(
          this, RegexPatternHelper.passwordNormal2AllowedWhitespace);

  ///
  bool get isPasswordNormal3 =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passwordNormal3);

  ///
  bool get isPasswordNormal3Withspace =>
      RegexPatternHelper.hasMatch(
          this, RegexPatternHelper.passwordNormal3AllowedWhitespace);

  ///
  bool get isPasswordHard =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.passwordHard);

  ///
  bool get isPasswordHardWithspace =>
      RegexPatternHelper.hasMatch(
          this, RegexPatternHelper.passwordHardAllowedWhitespace);

  ///
  bool get isHtmlTags =>
      RegexPatternHelper.hasMatch(this, RegexPatternHelper.htmlTags);
}
