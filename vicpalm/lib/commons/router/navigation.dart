// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/widgets.dart';
//
// import 'package:com_weclubbing_vicpalm/commons/router/router.gr.dart';
//
// /// 获取当前页
// RouteData getCurrentRoute(BuildContext context) {
//   return AutoRouter.of(context).current;
// }
//
// /// 是否位于当前页
// bool isCurrentRoute(BuildContext context, PageRouteInfo route) {
//   return getCurrentRoute(context).name == route.routeName;
// }
//
// /// 跳转到登录页
// void navigateToSignIn(BuildContext context) {
//   navigateTo(context, const SignInRoute());
// }
//
// /// 跳转到主页
// void navigateToHome(BuildContext context) {
//   navigateTo(context, const HomeRoute());
// }
//
// /// 跳转到指定页
// void navigateTo(BuildContext context, PageRouteInfo route) {
//   if (isCurrentRoute(context, route)) {
//     return;
//   }
//   AutoRouter.of(context).navigate(route);
// }
//
// ///
// void pushAll(BuildContext context, List<PageRouteInfo> routes) {
//   AutoRouter.of(context).pushAll(routes);
// }
//
// ///
// void pushTo(BuildContext context, PageRouteInfo route) {
//   if (isCurrentRoute(context, route)) {
//     return;
//   }
//   AutoRouter.of(context).push(route);
// }
//
// ///
// void popAndPushAll(BuildContext context, List<PageRouteInfo> routes) {
//   AutoRouter.of(context).popAndPushAll(routes);
// }
//
// ///
// void popAndPushTo(BuildContext context, PageRouteInfo route) {
//   AutoRouter.of(context).popAndPush(route);
// }
//
// /// 返回上一页
// void popRoute(BuildContext context) {
//   AutoRouter.of(context).pop();
// }
//
// ///
// void replaceAll(BuildContext context, List<PageRouteInfo> routes) {
//   AutoRouter.of(context).replaceAll(routes);
// }
//
// ///
// void replaceTo(BuildContext context, PageRouteInfo route) {
//   AutoRouter.of(context).replace(route);
// }
