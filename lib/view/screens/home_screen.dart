import 'package:audio_player/controller/home_controller.dart';
import 'package:audio_player/view/screens/about.dart';
import 'package:audio_player/view/widgets/custom_audio_player_title.dart';
import 'package:audio_player/view/widgets/custom_search.dart';
import 'package:audio_player/view/screens/play_audio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_audio_scan/local_audio_scan.dart';

// ignore: must_be_immutable
class MyHomePage extends StatelessWidget {
  MyHomePage({Key? key}) : super(key: key);
  HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          const CustomSearch(),
          IconButton(
              onPressed: () {
                Get.to(() => const About(),
                    transition: Transition.rightToLeftWithFade);
              },
              icon: const Icon(
                Icons.info,
                size: 30,
              ))
        ],
        title: const CustomAudioPlayerTitle(),
      ),
      body: FutureBuilder<List<AudioTrack>>(
        future: homeController.getTracks(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Sound Found!"),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, i) {
                  List<AudioTrack> audioTrack = snapshot.data!;
                  return ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    leading: const Icon(Icons.surround_sound_rounded),
                    title: Text(audioTrack[i].title),
                    subtitle: Text(audioTrack[i].artist),
                    onTap: () {
                      Get.to(() => const PlayAudio(), arguments: audioTrack[i]);
                    },
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
