import 'package:get/get.dart';
import 'package:local_audio_scan/local_audio_scan.dart';

class HomeController extends GetxController {
  Future<List<AudioTrack>> getTracks() async {
    List<AudioTrack> tracks = [];
    tracks = await LocalAudioScanner().scanTracks(filterJunkAudio: true);
    return tracks;
  }

  Future<List<AudioTrack>> getTracksWithFilters(String query) async {
    List<AudioTrack> tracksFilters = await getTracks();
    List<AudioTrack> filters = tracksFilters
        .where((audioTrack) =>
            audioTrack.title.contains(query) ||
            audioTrack.title.startsWith(query))
        .toList();
    return filters;
  }
}
