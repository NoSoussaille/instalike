import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  PostWidget({super.key});

  final List postItems = [
    {
      "pseudo": "Orkia",
      "avatar": "assets/avatars/avatar6.jpeg",
      "image": "assets/images/7.png",
      "description": "Une belle journée ensoleillée 🌞",
    },
    {
      "pseudo": "Momo",
      "avatar": "assets/avatars/avatar1.jpeg",
      "image": "assets/images/8.png",
      "description": "Pause café ☕️",
    },
    {
      "pseudo": "Moktar",
      "avatar": "assets/avatars/avatar2.jpeg",
      "image": "assets/images/9.png",
      "description": "Nouveau projet en cours 💻",
    },
    {
      "pseudo": "Zineb",
      "avatar": "assets/avatars/avatar4.jpeg",
      "image": "assets/images/10.png",
      "description": "Un peu de lecture 📖",
    },
    {
      "pseudo": "Zozo",
      "avatar": "assets/avatars/avatar5.jpeg",
      "image": "assets/images/certif.png",
      "description": "Certification obtenue 🎓",
    },
    {
      "pseudo": "Orkia",
      "avatar": "assets/avatars/avatar6.jpeg",
      "image": "assets/images/creation.jpg",
      "description": "Nouvelle création artistique 🎨",
    },
    {
      "pseudo": "Momo",
      "avatar": "assets/avatars/avatar1.jpeg",
      "image": "assets/images/idenvisu.jpg",
      "description": "Identité visuelle retravaillée ✨",
    },
    {
      "pseudo": "Moktar",
      "avatar": "assets/avatars/avatar2.jpeg",
      "image": "assets/images/image.png",
      "description": "Test d’affichage d’image 📷",
    },
    {
      "pseudo": "Zineb",
      "avatar": "assets/avatars/avatar4.jpeg",
      "image": "assets/images/image2.png",
      "description": "Une seconde image pour comparer 🖼️",
    },

    {
      "pseudo": "Orkia",
      "avatar": "assets/avatars/avatar6.jpeg",
      "image": "assets/images/maintenance.jpg",
      "description": "Mise en maintenance 🛠️",
    },
    {
      "pseudo": "Momo",
      "avatar": "assets/avatars/avatar1.jpeg",
      "image": "assets/images/refonte.jpg",
      "description": "Refonte de site web 💡",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: postItems.map((post) {
        return Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 10),
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 50,
              child: Row(
                children: [
                  CircleAvatar(backgroundImage: AssetImage(post['avatar'])),
                  SizedBox(width: 10),
                  Text(
                    post['pseudo'],
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(width: 5),
                  Image.asset('assets/images/certif.png', height: 18),
                  Expanded(child: Container()),
                  IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz)),
                ],
              ),
            ),
            Image.asset(
              post['image'],
              width: double.infinity,
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_outline),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.comment_outlined),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.send_outlined)),
                Expanded(child: Container()),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.bookmark_border_outlined),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Text(
                    post['pseudo'],
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 5),
                  Text(post["description"]),
                ],
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
