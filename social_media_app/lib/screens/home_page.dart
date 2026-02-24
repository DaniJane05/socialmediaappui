import 'package:flutter/material.dart';
import '../widgets/story_item.dart';
import '../widgets/post_item.dart';

class HomePage extends StatelessWidget {

  // =========================
  // STORY DATA
  // =========================
  // =========================
// STORY DATA
// =========================
  final List<Map<String, String>> stories = [
    {
      "username": "Your Story",
      "image": "https://picsum.photos/200?random=11",
    },
    {
      "username": "nica_jane",
      "image": "https://picsum.photos/200?random=12",
    },
    {
      "username": "CozyCoffee",
      "image": "https://picsum.photos/200?random=13",
    },
    {
      "username": "MidnightWarden",
      "image": "https://picsum.photos/200?random=14",
    },
    {
      "username": "StarryWhisper",
      "image": "https://picsum.photos/200?random=15",
    },
  ];


// =========================
// POST DATA
// =========================
  final List<Map<String, String>> posts = [
    {
      "username": "danica_j",
      "userImage": "https://picsum.photos/200?random=21",
      "postImage": "https://picsum.photos/500?random=31",
      "caption": "Mesmerizing the view",
    },
    {
      "username": "travelgram",
      "userImage": "https://picsum.photos/200?random=22",
      "postImage": "https://picsum.photos/500?random=32",
      "caption": "Adventure time ✈️",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          "𝙏𝙧𝙖𝙫𝙚𝙡𝙜𝙧𝙖𝙢",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(Icons.favorite_border),
          SizedBox(width: 15),
          Icon(Icons.send),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // =========================
            // STORIES SECTION
            // =========================
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: stories.map((story) {
                  return StoryItem(
                    username: story["username"]!,
                    imageUrl: story["image"]!,
                  );
                }).toList(),
              ),
            ),

            Divider(color: Colors.grey),

            // =========================
            // POSTS SECTION
            // =========================
            Column(
              children: posts.map((post) {
                return PostItem(
                  username: post["username"]!,
                  userImage: post["userImage"]!,
                  postImage: post["postImage"]!,
                  caption: post["caption"]!,
                );
              }).toList(),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
