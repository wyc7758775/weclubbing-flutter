import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../tooltip_area.dart';

///
abstract class DSTooltipDelegate {
  ///
  static final _defaultKey = UniqueKey();

  ///
  const DSTooltipDelegate({this.key});

  ///
  dynamic get entry;

  ///
  dynamic get skrim;

  ///
  bool get hasEntry => entry != null;

  ///
  bool get hasSkrim => skrim != null;

  ///
  final Key? key;

  ///
  Key get entryKey {
    final _key = key ?? DSTooltipDelegate._defaultKey;
    return ValueKey('__entry_${_key}__');
  }

  ///
  Key get skrimKey {
    final _key = key ?? DSTooltipDelegate._defaultKey;
    return Key('__skrim_${_key}__');
  }
}

///
class DSTooltipEntryDelegate extends DSTooltipDelegate {
  ///
  const DSTooltipEntryDelegate({
    this.context,
    this.area,
    Key? key,
  }) : super(key: key);

  @override
  Widget? get entry {
    final _context = context;
    return _context == null ? null : DSTooltipArea.of(_context).entry;
  }

  @override
  Widget? get skrim {
    final _context = context;
    return _context == null ? null : DSTooltipArea.of(_context).entry;
  }

  ///
  final BuildContext? context;

  ///
  final InheritedDSTooltipArea? area;

  ///
  DSTooltipEntryDelegate copyWith({
    BuildContext? context,
    InheritedDSTooltipArea? area,
  }) =>
      DSTooltipEntryDelegate(
        context: context ?? this.context,
        area: area ?? this.area,
      );
}

///
class DSTooltipOverlayDelegate extends DSTooltipDelegate {
  ///
  const DSTooltipOverlayDelegate({
    this.entry,
    this.skrim,
    Key? key,
  }) : super(key: key);

  @override
  final OverlayEntry? entry;

  @override
  final OverlayEntry? skrim;

  ///
  void markNeedsBuild() {
    entry?.markNeedsBuild();
    skrim?.markNeedsBuild();
  }

  ///
  DSTooltipOverlayDelegate copyWith({
    OverlayEntry? entry,
    OverlayEntry? skrim,
  }) =>
      DSTooltipOverlayDelegate(
        entry: entry ?? this.entry,
        skrim: skrim ?? this.skrim,
      );
}
