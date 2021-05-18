import 'dart:io';
import 'dart:isolate';

import 'package:moor/ffi.dart';
import 'package:moor/isolate.dart';
import 'package:moor/moor.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../model/list_item.dart';

part 'database.g.dart';

/// 不开启isolate
// LazyDatabase _openConnection() {
//   return LazyDatabase(() async {
//     final dbFolder = await getApplicationDocumentsDirectory();
//     final file = File(p.join(dbFolder.path, 'lbx_db.sqlite'));
//     return VmDatabase(file);
//   });
// }

/// 开启isolate
Future<MoorIsolate> _createMoorIsolate() async {
  final dir = await getApplicationDocumentsDirectory();
  final path = p.join(dir.path, 'ds_list_cache_db.sqlite');
  final receivePort = ReceivePort();
  await Isolate.spawn(
    _startBackground,
    _IsolateStartRequest(receivePort.sendPort, path),
  );
  return await receivePort.first as MoorIsolate;
}

void _startBackground(_IsolateStartRequest request) {
  final executor = VmDatabase(File(request.targetPath));
  final moorIsolate = MoorIsolate.inCurrent(
    () => DatabaseConnection.fromExecutor(executor),
  );
  request.sendMoorIsolate.send(moorIsolate);
}

///
class _IsolateStartRequest {
  final SendPort sendMoorIsolate;
  final String targetPath;

  _IsolateStartRequest(this.sendMoorIsolate, this.targetPath);
}

///
Future<DatabaseConnection> _connectAsync() async {
  final MoorIsolate isolate = await _createMoorIsolate();
  return isolate.connect();
}

///
@UseMoor(tables: [DSListCacheTable], daos: [DSListItemModel])
class DSListDatabase extends _$DSListDatabase {
  ///
  static final DSListDatabase _share =
      DSListDatabase.connect(DatabaseConnection.delayed(_connectAsync()));

  ///
  static DSListDatabase get share => _share;

  ///
  factory DSListDatabase() => _share;

  ///
  // DSListDatabase._() : super(_openConnection());

  ///
  DSListDatabase.connect(DatabaseConnection connection)
      : super.connect(connection);

  /// 2021-05-06 19:13:57
  @override
  int get schemaVersion => 1;
}
