part of '../weclubbing_helper.dart';

/// https://github.com/Workiva/fluri
class UriHelper extends UriHelperMixin {
  ///
  UriHelper([String? uri]) {
    this.uri = Uri.parse(uri ?? '');
  }

  ///
  UriHelper.from(UriHelper uriHelper) : this.fromUri(uriHelper.uri);

  ///
  UriHelper.fromUri(Uri uri) {
    this.uri = uri;
  }

  @override
  String toString() => uri.toString();
}

///
class UriHelperMixin {
  ///
  Uri _uri = Uri.parse('');

  ///
  Uri get uri => _uri;

  set uri(Uri? uri) {
    _uri = uri ?? Uri.parse('');
  }

  ///
  String get scheme => _uri.scheme;

  set scheme(String scheme) {
    _uri = _uri.replace(scheme: scheme);
  }

  ///
  String get host => _uri.host;

  set host(String host) {
    _uri = _uri.replace(host: host);
  }

  ///
  int get port => _uri.port;

  set port(int port) {
    _uri = _uri.replace(port: port);
  }

  ///
  String get path => _uri.path;

  set path(String path) {
    _uri = _uri.replace(path: path);
  }

  ///
  Iterable<String> get pathSegments => _uri.pathSegments;

  set pathSegments(Iterable<String> pathSegments) {
    _uri = _uri.replace(pathSegments: pathSegments);
  }

  ///
  void appendToPath(String pathToAppend) {
    var normalizedPathToAppend = pathToAppend;
    if (path.endsWith('/') && pathToAppend.startsWith('/')) {
      normalizedPathToAppend = pathToAppend.substring(1);
    }
    path = '$path$normalizedPathToAppend';
  }

  ///
  void addPathSegment(String pathSegment) {
    pathSegments = pathSegments.toList()..add(pathSegment);
  }

  ///
  String get query => _uri.query;

  set query(String query) {
    _uri = _uri.replace(query: query);
  }

  ///
  Map<String, String> get queryParameters => _uri.queryParameters;

  set queryParameters(Map<String, String> queryParameters) {
    _uri = _uri.replace(queryParameters: queryParameters);
  }

  ///
  Map<String, List<String>> get queryParametersAll => _uri.queryParametersAll;

  set queryParametersAll(Map<String, Iterable<String>> queryParameters) {
    _uri = _uri.replace(queryParameters: queryParameters);
  }

  ///
  ///
  void setQueryParam(String param, dynamic /*String|Iterable<String>*/ value) {
    if (value is! String && value is! Iterable<String>) {
      throw ArgumentError.value(
          value,
          'value',
          'Must be a String or '
              'Iterable<String>');
    }

    updateQuery(<String, dynamic /*String|Iterable<String>*/ >{param: value});
  }

  ///
  void removeQueryParam(String param) {
    _uri = _uri.replace(
        queryParameters: <String, dynamic /*String|Iterable<String>*/ >{
          for (final key in queryParametersAll.keys)
            if (key != param) key: List.of(queryParametersAll[key]!),
        });
  }

  ///
  void updateQuery(
      Map<String, dynamic /*String|Iterable<String>*/ > queryParametersToUpdate,
      {bool mergeValues = false}) {
    final newQueryParameters = <String, Set<String>>{};

    // Copy the current query param values.
    queryParametersAll.forEach((key, value) {
      newQueryParameters[key] = value.toSet();
    });

    // Update the query using the given params.
    queryParametersToUpdate.forEach((key, dynamic value) {
      // Initialize or reset the value list if it either does not already exist,
      // or if we're not merging values.
      if (!mergeValues || !newQueryParameters.containsKey(key)) {
        newQueryParameters[key] = <String>{};
      }

      // Add the param value(s) while eliminating duplicates.
      // Throw an ArgumentError if any value is invalid.
      if (value is String) {
        newQueryParameters[key]!.add(value);
      } else if (value is Iterable<String>) {
        newQueryParameters[key]!.addAll(value);
      } else {
        throw ArgumentError('Query parameter "$key" has value "$value" '
            'which is not a String or an Iterable<String>.');
      }
    });

    _uri = _uri.replace(queryParameters: newQueryParameters);
  }

  ///
  String get fragment => _uri.fragment;

  set fragment(String fragment) {
    _uri = _uri.replace(fragment: fragment);
  }
}
