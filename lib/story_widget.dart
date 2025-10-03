import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  StoryWidget({super.key});

  final List storyItems = [
    {"pseudo": "Orkia", "photo": "assets/avatars/avatar6.jpeg"},
    {"pseudo": "Momo", "photo": "assets/avatars/avatar1.jpeg"},
    {"pseudo": "Moktar", "photo": "assets/avatars/avatar2.jpeg"},
    {"pseudo": "Zineb", "photo": "assets/avatars/avatar4.jpeg"},
    {"pseudo": "Zozo", "photo": "assets/avatars/avatar5.jpeg"},
    {"pseudo": "Orkia", "photo": "assets/avatars/avatar6.jpeg"},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: storyItems.map((story) {
          return Container(
            width: 90,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(255, 255, 57, 57),
                        Color.fromARGB(255, 132, 18, 117),
                        Color.fromARGB(255, 238, 255, 0),
                        Color.fromARGB(255, 244, 54, 219),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: CircleAvatar(
                    backgroundImage: AssetImage(story['photo']),
                    radius: 40,
                  ),
                ),
                Text(
                  story['pseudo'],
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
