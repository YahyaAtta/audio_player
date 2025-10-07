import 'package:audio_player/controller/home_controller.dart';
import 'package:audio_player/view/screens/play_audio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_audio_scan/local_audio_scan.dart';

class Search extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () {
            query = "";
          },
          icon: const Icon(Icons.close_rounded))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          close(context, null);
        },
        icon: const Icon(Icons.arrow_back_ios_new_sharp));
  }

  @override
  Widget buildResults(BuildContext context) {
    return Text(
        query = query == "" ? 'No Selected Item' : 'Selected Item $query');
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return query == ""
        ? GetBuilder<HomeController>(
            builder: (controller) => FutureBuilder<List<AudioTrack>>(
                  future: controller.getTracks(),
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
                            List<AudioTrack> track = snapshot.data!;
                            return ListTile(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              leading: const Icon(Icons.surround_sound_rounded),
                              title: Text(track[i].title),
                              subtitle: Text(track[i].artist),
                              onTap: () {
                                Get.to(() => const PlayAudio(),
                                    arguments: track[i]);
                              },
                            );
                          },
                        ),
                      );
                    }
                  },
                ))
        : GetBuilder<HomeController>(
            builder: (c) => FilterWidget(query: query));
  }
}

class FilterWidget extends StatelessWidget {
  final String query;
  // ignore: prefer_const_constructors_in_immutables
  FilterWidget({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => FutureBuilder<List<AudioTrack>?>(
        future: controller.getTracksWithFilters(query),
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
                  List<AudioTrack> tracks = snapshot.data!;
                  return ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    leading: const Icon(Icons.surround_sound_rounded),
                    title: Text(tracks[i].title),
                    subtitle: Text(tracks[i].album),
                    onTap: () {
                      Get.to(() => const PlayAudio(), arguments: tracks[i]);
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
