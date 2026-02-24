import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  final String username;
  final String imageUrl;

  const StoryItem({
    required this.username,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundImage: NetworkImage(imageUrl),
          ),
          SizedBox(height: 5),
          Text(
            username,
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
