import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class FlutterEsign {
  static const MethodChannel _channel = MethodChannel('flutter_esign');

  /// ios
  /// e577386e4e376b675fa92ff2a8420218
  /// jDTUup48hF1+PL6BS9XcigDtF0xp9YPw8N1dBxjGkqVjiR7Juyp6ZwNQsB2+Klnml0B1TlWrKRySm7IaMKBYpDP6Ru3GqT5BEf4ye8d6gTsm4d/WmOW6ganZyigSoJQF/VqDyIhI+6fIuJ70gUUgec5HFXmeLcCjw937MCe8qdrMkqHcwxgoXb0outIn9KSpD8t7ZfjtBLiZa7Nhk1Mjvdinokg9jPf+8MiMDb7d6odWbJyq0beAMAX+AIvgm6olSvDRDRmFQgSW18ORo3LXVEPfqSJtT2zERXonTVzBraYJa5i34Vjlrh6OEm/UVJXrd/KQ6+Z5TfnzuGN2Pkq10RfaBJAB51sP0wMOsLH5WZwSkIy09I9DC+4butMDw8sBFTpIHZXRdMD47kAJZ1Nr7F8rf2Suul3nqSJVsAPIuJtC0maYvP0YfPnbwvtdgWLenxWKPyudRqpEkUgoTTLVOb2ba6KoE+PMEkseIperrJ1+Nq0y2nx10QexH/xMoqWj63O514e74Q17NVeB8bTsgCiXqQXg6eD2Dozj3nZHVppL7iNaWSBKmerbsjaphpC7/CLRQeXC5c+LeG/A2Q/q0hfYykCTVhYUZdgBaIEsOtoO4HyKGf1mJ5NW+opxDo+rcCoZsL8E+kc06t5UuFu1K23ZCj3domKIRMCd+5+hdFApYfaKxvN3xWeI69JwKyeM/PEypanF2BynX+Z90gXTapN3Pf2vxLePOy1E4htfnlcjGPoxKr9gU2ACAQ+lyr81
  /// android
  /// 0e6e77f52bb90be2f39b09c6e2db8f48
  /// SZycFqWG5Db7BuqB6llRnYHhatc4HBVdPoeeUodYZCD12JbpHSInIASVoQmsF72Ya3AV8SIx3utld/mn0Jw+npsKT+o6ee1IvRKJlCAbzL8auJs8oQozxSFGE+9EslddXRl2B7s+6XddD18jlAME8BGU1H1viPQHLH6c/Rjc7KAH07NkkczzufbZdmhqLN/TaJeby3b84SyDJXnqZt89x/f7/FTwhFoCfwx0ed0yvP4hQRDWmibWDfgu7aaGSFj99aAe7BXAIkPnoU15ymKm3BLU49m5cOI1y0y/U3ivR7paCjs7Izu4+eUzvTu5AUleCt/MbAZB4TXssyb8Sau77knESjWmwMSYTej6SRKg42qlwU4iV1iEom4T4sVp57hydX3Ww3b958dnHIgkxTluol201rnoXJZIAcOAFQKkPEEMwkRka8KOR2mMC7+GcpgqFP7eplgFghrtU8ibTlI8KsL5BW48BTfjEt0gfsVrWdr26N7u5ESTsgvkDS/5Wjnrutk1CgOHUYNrXW6zFJORkVTxvFpihtxQLnGCB6YRYkfcvHiABZFCHcxRzkhCm/bFHejUCbkWDeqNyUX0LWQkry8g2yhSuXt3j/DdVd41FFRaDTZXiITItppv8iXmZD2XBbGWhYFOLLPev3zhyrtcBvtgGOBb59Ma1VquK2HscfUQjqlqe/HOrJx0XO2Sel+wiHH3iNMHOj/F528Xhkoi9+3o7zvttDa+fYv/QIv8a5kdg+EMq74etstgOwO1YUut
  static Future<void> init(String key, String license) async {
    await _channel.invokeMethod('init', <String, String>{
      'key': key,
      'license': license,
    });
  }

  static Future<void> startH5(String url) async {
    await _channel.invokeMethod('startH5', <String, String>{'url': url});
  }

  /// 单例
  static FlutterEsign? _singleton;

  /// 单例
  factory FlutterEsign() {
    _singleton ??= FlutterEsign._();
    return _singleton!;
  }

  /// 构造
  FlutterEsign._() {
    Future<void> _call(MethodCall call) async {
      debugPrint('FlutterEsign call: $call');
    }
    _channel.setMethodCallHandler(_call);
  }
}
