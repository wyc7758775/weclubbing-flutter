const String getPageTemplate = '''
get_x.GetPage(
  name: '{{{name}}}',
  page: () => {{{page}}}(),
  popGesture: {{{popGesture}}},
  transition: get_x.Transition.{{{transition}}},
  maintainState: {{{maintainState}}},
  opaque: {{{opaque}}},
  fullscreenDialog: {{{fullscreenDialog}}},
  binding: {{{binding}}},
  bindings: {{{bindings}}},
),
''';
