import 'help.dart';
import 'output.dart';
import 'package.dart';
import 'path.dart';
import 'routes_file_output.dart';

///
class Args {
  ///
  factory Args() => _args ??= Args._();

  ///
  Args._()
      : help = Help(),
        path = Path(),
        output = Output(),
        routesFileOutput = RoutesFileOutput(),
        package = Package();

  ///
  static Args? _args;

  ///
  final Help help;

  ///
  final Path path;

  ///
  final Output output;

  ///
  final RoutesFileOutput routesFileOutput;

  ///
  final Package package;

  ///
  bool get isPackage => package.value!;

  ///
  String? get outputPath => output.value;

  ///
  String? get routesFileOutputPath => routesFileOutput.value;
}
