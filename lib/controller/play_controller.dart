import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_audio_scan/local_audio_scan.dart';

class PlayerController extends GetxController {
  AudioPlayer player = AudioPlayer();
  AudioTrack? audioData;
  double turns = 0;
  double position = 0;
  Duration? duration = const Duration(seconds: 0);
  bool isChecked = false;
  Color color = Colors.white;
  double value = 0.0;
  bool isPlaying = false;
  Future initPlayer() async {
    await player.setSource(DeviceFileSource(audioData!.filePath));
    duration = await player.getDuration();
    duration = duration;
    update();
  }

  Future onChangedDuration(double v) async {
    if (isPlaying == true) {
      await player.pause();
      isPlaying = false;
      value = v;
      update();
    } else {
      isPlaying = false;
      value = v;
      update();
    }
  }

  Future onChangedEndDuration(double newValue) async {
    value = newValue;
    isPlaying = true;
    update();
    await player.pause();
    await player.seek(Duration(seconds: newValue.toInt()));
    await player.resume();
    turns = duration!.inSeconds * 1.0;
    isPlaying = true;
    update();
  }

  Future changePlays() async {
    isPlaying = !isPlaying;
    if (isPlaying == false) {
      await player.pause();
      turns = 0.0;
      isPlaying = false;
      update();
    } else {
      await player.resume();
      isPlaying = true;
      turns = duration!.inSeconds * 1.0;
      update();
      player.onPositionChanged.listen((position) {
        value = position.inSeconds.toDouble();
        update();
      });
      player.onPlayerComplete.listen((event) {
        isPlaying = false;
        turns = 0.0;
        value = 0.0;
        update();
      });
    }
  }

  String get currentPosititon =>
      "${(value / 60).floor() < 10 ? "0${(value / 60).floor()}" : (value / 60).floor()}:${(value % 60).floor() < 10 ? "0${(value % 60).floor()}" : (value % 60).floor()}";
  String get totalDuration =>
      "${duration!.inMinutes < 10 ? "0${duration!.inMinutes}" : duration!.inMinutes}:${duration!.inSeconds % 60 < 10 ? "0${duration!.inSeconds % 60}" : duration!.inSeconds % 60}";
  @override
  void onInit() {
    audioData = Get.arguments;

    super.onInit();
  }

  @override
  void onReady() {
    initPlayer();
    super.onReady();
  }

  @override
  void onClose() {
    player.dispose();
    super.onClose();
  }
}
