import 'dart:math' as math;

import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glass/glass.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:myportfoliow/gen/assets.gen.dart';
import 'package:myportfoliow/gen/colors.gen.dart';
import 'package:myportfoliow/helpers/customClipper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final top2 = MediaQueryData.fromView(View.of(context)).padding.top;
    return Scaffold(
      body: Container(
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
        child: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            SliverPadding(
              
              padding:EdgeInsetsGeometry.all(30.w) ,
              sliver: SliverToBoxAdapter(
                
                child: Container(
                  
                  child: Wrap(
                    direction: screenWidth > 600
                        ? Axis.horizontal
                        : Axis.vertical,
                    children: [
                     Wrap(
                    direction:  Axis.vertical,
                        
            
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(1000.r),
                              image: DecorationImage(
                                image: AssetImage(Assets.images.jahid.path),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          Text('ksadjflkasjdflkasdjfkdsf asdfasdfasdf dfasdfasdfasdf asdfasdfasdf asdfasdf sdf asdfadf '),
                          Text('ksadjflkasjdflkasdjfkdsf asdfasdfasdf dfasdfasdfasdf asdfasdfasdf asdfasdf sdf asdfadf '),
                        ],
                      ),
                     
                     Center(
        child: Transform.rotate(
          angle: -math.pi / 12.0, // Rotate by -15 degrees (clockwise)
          child: Container(
            padding: const EdgeInsets.all(8.0),
            color: Colors.blue,
            child: const Text(
              'Tilted Box',
              style: TextStyle(color: Colors.white, fontSize: 25),
            ),
          ),
        ),
      ),
      Center(
        child: Transform.scale(
          //angle: -math.pi / 12.0, // Rotate container (-15°)
          child: Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue,
            child: Transform.rotate(
              angle: math.pi / 12.0, // Counter-rotate text (+15°)
              child: const Text(
                'Tilted Box',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
        ),
      ),
                    ],
                  ),
                ).asGlass(
                    enabled: true,
                    tintColor:Colors.lightBlueAccent,
                    clipBorderRadius: BorderRadius.circular(15.0),
                  ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
