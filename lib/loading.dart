import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:myportfoliow/constants/app_constants.dart';
import 'package:myportfoliow/features/home/presentation/home_screen.dart';
import 'package:myportfoliow/gen/assets.gen.dart';
import 'package:myportfoliow/gen/colors.gen.dart';
import 'package:myportfoliow/helpers/all_routes.dart';
import 'package:myportfoliow/helpers/navigation_service.dart';
import 'package:myportfoliow/networks/dio/dio.dart';
import 'package:myportfoliow/splash_screen.dart';
import 'helpers/di.dart';
import 'helpers/helper_methods.dart';
import 'package:myportfoliow/navigation_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  loadInitialData() async {
    await setInitValue();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return SplashScreen();
    } else {
      //  WidgetsBinding.instance.addPostFrameCallback((_) {
      //   NavigationService.navigateToReplacement(Routes.onbordingScreens);
      // });
      return HomeScreen();

 
    }
  }
}
