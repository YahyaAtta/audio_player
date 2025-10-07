import 'package:audio_player/controller/play_controller.dart';
import 'package:audio_player/view/widgets/modern_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlayAudio extends StatefulWidget {
  const PlayAudio({super.key});

  @override
  State<PlayAudio> createState() => _PlayAudioState();
}

class _PlayAudioState extends State<PlayAudio> {
  final PlayerController playerController = Get.put(PlayerController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.arrow_back_ios_new),
                ),
              ],
            ),
            GetBuilder<PlayerController>(
              builder: (controller) => Center(
                child: AnimatedRotation(
                  duration: Duration(
                    seconds: controller.isPlaying == true
                        ? 2 * controller.duration!.inSeconds
                        : 2,
                  ),
                  turns: controller.turns,
                  onEnd: () {},
                  child: Container(
                    alignment: Alignment.center,
                    margin: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.fromARGB(255, 10, 232, 244),
                          Color.fromARGB(255, 32, 50, 255),
                          Color.fromARGB(255, 3, 7, 26),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_circle_rounded,
                      size: 120,
                      color: Color.fromARGB(255, 156, 162, 228),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              playerController.audioData!.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26),
            ),
            Text(
              playerController.audioData!.album,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add_box_rounded, size: 34),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_rounded, size: 34),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.repeat, size: 34),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.remove_circle_rounded, size: 34),
                ),
              ],
            ),
            const SizedBox(height: 40),
            GetBuilder<PlayerController>(
              builder: (controller) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.currentPosititon,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: controller.color,
                    ),
                  ),
                  Expanded(
                      child: Slider.adaptive(
                    value: controller.value,
                    onChanged: (v) async {
                      await playerController.onChangedDuration(v);
                    },
                    onChangeEnd: (newValue) async {
                      await playerController.onChangedEndDuration(newValue);
                    },
                    min: 0.0,
                    max: controller.duration!.inSeconds.toDouble(),
                    activeColor: const Color.fromARGB(255, 13, 46, 210),
                  )),
                  Text(
                    controller.totalDuration,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            GetBuilder<PlayerController>(
                builder: (controller) => Center(
                      child: GestureDetector(
                        onTap: () async {
                          await playerController.changePlays();
                        },
                        child: PlayerIcon(
                          innerSize: 54,
                          outerSize: 63,
                          iconSize: 40,
                          icon: controller.isPlaying == false
                              ? Icons.play_arrow_rounded
                              : Icons.pause_rounded,
                        ),
                      ),
                    )),
          ],
        ),
      ),
    );
  }
}
