import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WaveSplashScreen extends StatelessWidget {
  const WaveSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final side = MediaQuery.sizeOf(context).shortestSide * 0.48;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: bg,
        statusBarIconBrightness:
            Theme.of(context).brightness == Brightness.dark
                ? Brightness.light
                : Brightness.dark,
      ),
      child: ColoredBox(
        color: bg,
        child: SafeArea(
          child: Center(
            child: SizedBox(
              width: side,
              height: side,
              child: const Image(
                image: AssetImage('assets/splash/wave_orb.webp'),
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
                gaplessPlayback: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// this code was written by WAVES