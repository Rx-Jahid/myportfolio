import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:myportfoliow/gen/assets.gen.dart';
import 'package:myportfoliow/gen/colors.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      
      child: Container(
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
      ).animate().fadeIn(duration: 100.ms)
    );
  }
}