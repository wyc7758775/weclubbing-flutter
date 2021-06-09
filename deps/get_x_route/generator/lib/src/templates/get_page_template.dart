///
const String getPageTemplate = '''
get_x.GetPage(
  name: '{{{name}}}',
  page: () => {{{page}}}(),
  popGesture: {{{popGesture}}},
  transition: get_x.Transition.{{{transition}}},
  fullscreenDialog: {{{fullscreenDialog}}},
  maintainState: {{{maintainState}}},
  opaque: {{{opaque}}},
  binding: {{{binding}}},
  bindings: {{{bindings}}},
  middlewares: {{{middlewares}}},
),
''';
