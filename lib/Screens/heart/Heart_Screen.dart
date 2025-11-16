import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HeartScreen extends StatefulWidget {
  const HeartScreen({super.key});

  @override
  State<HeartScreen> createState() => _HeartScreenState();
}

class _HeartScreenState extends State<HeartScreen> {
  final List<Map<String, String>> activities = [
    {
      'user': 'karennne',
      'action': 'liked 3 posts.',
      'time': '3h',
      'image': 'https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
    {
      'user': 'kiero_d, zackjohn and craig_love',
      'action': 'liked joshua_l photo.',
      'time': '3h',
      'image': 'https://images.pexels.com/photos/1108099/pexels-photo-1108099.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
    {
      'user': 'kiero_d',
      'action': 'started following craig_love.',
      'time': '3h',
      'image': 'https://images.pexels.com/photos/3225517/pexels-photo-3225517.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
    {
      'user': 'craig_love',
      'action': 'liked 8 posts.',
      'time': '3h',
      'image': 'https://images.pexels.com/photos/20787/pexels-photo-20787.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
    {
      'user': 'maxjacobson and zackjohn',
      'action': "liked mis_potter's post.",
      'time': '3h',
      'image': 'https://images.pexels.com/photos/247322/pexels-photo-247322.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
    {
      'user': 'karennne',
      'action': "liked martini_rond's comment: @martini_rond Nice!",
      'time': '3h',
      'image': 'https://images.pexels.com/photos/736230/pexels-photo-736230.jpeg?auto=compress&cs=tinysrgb&w=600'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Activity', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final item = activities[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(item['image']!),
            ),
            title: Text(
              item['user']!,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              item['action']!,
              style: TextStyle(color: Colors.white70),
            ),
            trailing: Text(
              item['time']!,
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
          );
        },
      ),
    );
  }
}