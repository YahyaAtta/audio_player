import 'package:audio_player/view/widgets/modern_icon.dart';
import 'package:flutter/material.dart';

class CustomAudioPlayerTitle extends StatelessWidget {
  const CustomAudioPlayerTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        PlayerIcon(
          innerSize: 36,
          outerSize: 43,
          iconSize: 30,
          icon: Icons.play_arrow_rounded,
        ),
        SizedBox(
          width: 10,
        ),
        Text("Audio Player"),
      ],
    );
  }
}
