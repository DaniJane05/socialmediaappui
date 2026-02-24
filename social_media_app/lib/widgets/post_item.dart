import 'package:flutter/material.dart';

class PostItem extends StatelessWidget {
  final String username;
  final String userImage;
  final String postImage;
  final String caption;

  const PostItem({
    required this.username,
    required this.userImage,
    required this.postImage,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // USER AVATAR (SEPARATE IMAGE)
        ListTile(
          leading: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(userImage),
          ),
          title: Text(
            username,
            style: TextStyle(color: Colors.white),
          ),
          trailing: Icon(Icons.more_vert, color: Colors.white),
        ),

        Image.network(postImage),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.favorite_border, color: Colors.white),
              SizedBox(width: 15),
              Icon(Icons.chat_bubble_outline, color: Colors.white),
              SizedBox(width: 15),
              Icon(Icons.send, color: Colors.white),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "$username  $caption",
            style: TextStyle(color: Colors.white),
          ),
        ),

        SizedBox(height: 20),
      ],
    );
  }
}
