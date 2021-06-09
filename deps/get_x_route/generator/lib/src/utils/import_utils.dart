///
class ImportHelper {
  final List<_ImportObject> _imports = [];

  ///
  _ImportObject addPath(String path) {
    if (path == null || path == "") {
      return null;
    }
    if (_imports.any((e) => e.path == path)) {
      return _imports.firstWhere((e) => e.path == path);
    }
    final _ImportObject importObject = _ImportObject(path);
    _imports.add(importObject);

    return importObject;
  }

  @override
  String toString() {
    return _imports.map((e) => e.toString()).join("\n");
  }
}

class _ImportObject {
  final String path;

  _ImportObject(this.path);

  @override
  String toString() {
    return "import '$path'";
  }
}
