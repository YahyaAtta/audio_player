import 'package:audio_player/view/screens/search.dart';
import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: () {
          showSearch(context: context, delegate: Search());
        },
        icon: const Icon(Icons.search_rounded));
  }
}
