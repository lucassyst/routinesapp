import 'package:flutter/material.dart';

class Navigation {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static pushReplacement(String path, {dynamic arguments}) {
    return navigatorKey.currentState!
        .pushReplacementNamed(path, arguments: arguments);
  }

  static pushNamed(String path, {Object? arguments, bool forRoot = false}) {
    return navigatorKey.currentState!.pushNamed(path, arguments: arguments);
  }

  static popAndPushNamed(String path,
      {Object? arguments, bool forRoot = false}) {
    return navigatorKey.currentState!
        .popAndPushNamed(path, arguments: arguments);
  }

  static pop<T extends Object?>([T? result]) {
    return navigatorKey.currentState?.pop(result);
  }

  static popUntil(String path) {
    return navigatorKey.currentState!.popUntil(ModalRoute.withName(path));
  }
}
