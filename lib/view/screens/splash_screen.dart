import 'dart:io';

import 'package:audio_player/view/screens/home_screen.dart';
import 'package:audio_player/view/widgets/modern_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:local_audio_scan/local_audio_scan.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation? _animation;
  Duration duration = const Duration(seconds: 3);
  void moveAnimation() async {
    _controller = AnimationController(vsync: this, duration: duration);
    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller!)
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((s) {});
    _controller!.forward();
  }

  Future checkPremission() async {
    late bool hasPermission;
    hasPermission = await LocalAudioScanner().checkPermission();
    if (hasPermission) {
    } else {
      hasPermission = await LocalAudioScanner().requestPermission();
      if (hasPermission) {
        Get.offNamed("/home");
      } else {
        exit(0);
      }
    }
    return hasPermission;
  }

  @override
  void initState() {
    moveAnimation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedRotation(
        duration: const Duration(seconds: 3),
        turns: _animation!.value * 1,
        onEnd: () async {
          bool s = await checkPremission();
          if (s == true) {
            setState(() {});
            _controller!.dispose();
            Get.off(() => MyHomePage());
          } else {}
        },
        child: const Center(
          child: PlayerIcon(
            outerSize: 133,
            innerSize: 115,
            iconSize: 85,
            icon: Icons.play_arrow_rounded,
          ),
        ),
      ),
    );
  }
}
