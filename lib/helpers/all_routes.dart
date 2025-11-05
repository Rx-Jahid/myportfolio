import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:myportfoliow/navigation_screen.dart';
import '../loading.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();

  static Routes get instance => _routes;
  static const String loadingScreen = '/loading';
  static const String onbordingScreens = '/onbordingScreens';
  static const String HomeScreen = '/HomeScreen';
  
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loadingScreen:
        return Platform.isAndroid || kIsWeb
            ? _FadedTransitionRoute(widget: const Loading(), settings: settings)
            : CupertinoPageRoute(builder: (context) => const Loading());
      case Routes.loadingScreen:
        return Platform.isAndroid || kIsWeb
            ? _FadedTransitionRoute(widget: const Loading(), settings: settings)
            : CupertinoPageRoute(builder: (context) => const Loading());

      // case Routes.documentsVerified:
      // case Routes.mainNavigationBar:
      //   final args = settings.arguments as Map? ?? {};
      //   return Platform.isAndroid || kIsWeb
      //       ? _FadedTransitionRoute(
      //           widget: MainNavigationBar(pageNum: args['pageNum']),
      //           settings: settings,
      //         )
      //       : CupertinoPageRoute(
      //           builder: (context) =>
      //               MainNavigationBar(pageNum: args['pageNum']),
      //         );

      // case Routes.uploadedStaffInfoScreen:
      //   final args = settings.arguments as Map? ?? {};
      //   // Use a default empty list if args["csvData"] is null
      //   final csvData = args["data"] as List<List<dynamic>>? ?? [];

      //   return Platform.isAndroid || kIsWeb
      //       ? _FadedTransitionRoute(
      //           widget: UploadedStaffInfoScreen(data: csvData),
      //           settings: settings,
      //         )
      //       : CupertinoPageRoute(
      //           builder: (context) => UploadedStaffInfoScreen(data: csvData),
      //         );

      // case Routes.jobDetailTwoScreens:
      //       return Platform.isAndroid || kIsWeb
      //           ? _FadedTransitionRoute(
      //               widget: const JobDetail(), settings: settings)
      //           : CupertinoPageRoute(builder: (context) => const StaffTypeScreen());

      // case Routes.fullTimeJobScreen:
      //   return Platform.isAndroid || kIsWeb
      //       ? _FadedTransitionRoute(

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 500),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(
                opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
                child: child,
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
