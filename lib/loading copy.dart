import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:myportfoliow/gen/assets.gen.dart';
import 'package:myportfoliow/gen/colors.gen.dart';
import 'helpers/helper_methods.dart';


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
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              // bottom-right
              AppColors.cEAF4FF,
              AppColors.cCFE8FF,
            ],
          ),
        ),
        child: Center(
          child: Assets.loti.mobileAppShowcase.lottie(
            fit: BoxFit.contain,
            repeat: true,
          ),
        ),
      ).animate().fadeIn(duration: 100.ms);
    } else {
      //  WidgetsBinding.instance.addPostFrameCallback((_) {
      //   NavigationService.navigateToReplacement(Routes.onbordingScreens);
      // });

      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              // bottom-right
              const Color.fromARGB(255, 9, 122, 244),
              const Color.fromARGB(255, 219, 12, 12),
            ],
          ),
        ),
      ).animate().fadeIn(duration: 500.ms);
    }
  }
}
