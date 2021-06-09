///
const String getPagesTemplate = '''
import 'package:get/get.dart' as get_x;
{{{imports}}}

class GetXRoutePages {
  final pages = [
    // GetPage(
    //   name: 'Any',
    //   page: () => Any(),
    //   ...,
    // ),
    {{{routes}}}
  ];
}
''';
