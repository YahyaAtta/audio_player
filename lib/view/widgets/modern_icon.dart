import 'package:flutter/material.dart';

class PlayerIcon extends StatelessWidget {
  final double outerSize;
  final double innerSize;
  final double iconSize;
  final IconData icon;
  const PlayerIcon(
      {super.key,
      required this.outerSize,
      required this.innerSize,
      required this.iconSize,
      required this.icon});
  // 93 80
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          alignment: Alignment.center,
          height: outerSize,
          width: outerSize,
          decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 10, 232, 244),
                    Color.fromARGB(255, 32, 50, 255),
                    Color.fromARGB(255, 3, 7, 26),
                    // Colors.orange.shade700,
                    // Colors.pink.shade700,
                    // Colors.purple.shade900,
                  ])),
          child: Container(
            height: innerSize,
            width: innerSize,
            decoration: const BoxDecoration(
              color: Color(0xFF000218),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: iconSize), // size 55
          ),
        ),
      ],
    );
  }
}
