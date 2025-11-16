import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> messages = [
    {
      'username': 'joshua_l',
      'message': 'Have a nice day, bro!',
      'time': 'now',
      'image': 'https://randomuser.me/api/portraits/men/1.jpg'
    },
    {
      'username': 'karennne',
      'message': 'I heard this is a good movie',
      'time': 'now',
      'image': 'https://randomuser.me/api/portraits/women/2.jpg'
    },
    {
      'username': 'martini_rond',
      'message': 'See you on the next meeting!',
      'time': '15m',
      'image': 'https://randomuser.me/api/portraits/men/3.jpg'
    },
    {
      'username': 'andrewww_',
      'message': 'Sounds good 😂😂😂',
      'time': '20m',
      'image': 'https://randomuser.me/api/portraits/men/4.jpg'
    },
    {
      'username': 'kiero_d',
      'message': 'The new design looks cool, b...',
      'time': '1m',
      'image': 'https://randomuser.me/api/portraits/men/5.jpg'
    },
    {
      'username': 'maxjacobson',
      'message': 'Thank you, bro!',
      'time': '2h',
      'image': 'https://randomuser.me/api/portraits/men/6.jpg'
    },
    {
      'username': 'jamie.franco',
      'message': "Yeap, I'm going to travel in To...",
      'time': '4h',
      'image': 'https://randomuser.me/api/portraits/women/7.jpg'
    },
    {
      'username': 'm_humphrey',
      'message': 'Instagram UI is pretty good',
      'time': '5h',
      'image': 'https://randomuser.me/api/portraits/men/8.jpg'
    },
    {
      'username': 'm_huey',
      'message': 'Instagram UI is pretty good',
      'time': '5h',
      'image': 'https://randomuser.me/api/portraits/men/8.jpg'
    },
    {
      'username': 'h_phrey',
      'message': 'Instagram UI is pretty good',
      'time': '5h',
      'image': 'https://randomuser.me/api/portraits/men/8.jpg'
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: AppBar(
            toolbarHeight: 88,
            backgroundColor: Colors.black,
            leading: IconButton(
              onPressed: () {},
              icon: Icon(CupertinoIcons.back, color: Colors.white),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sujal_dave',
                  style: TextStyle(color: Colors.white),
                ),
                Icon(Icons.keyboard_arrow_down, color: Colors.white),
              ],
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(Icons.add, color: Colors.white),
                onPressed: () {
                  // Add action
                },
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFF262626),
                borderRadius: BorderRadius.circular(5),
              ),
              child: TextField(
                controller: searchController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  icon: Icon(Icons.search), // placeholder icon
                  hintText: 'Search',
                  hintStyle: TextStyle(color: Colors.white54),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(msg['image']!),
                  ),
                  title: Text(
                    msg['username']!,
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    msg['message']!,
                    style: TextStyle(color: Colors.white70),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        msg['time']!,
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      Icon(Icons.camera_alt_outlined,
                          color: Colors.white54, size: 20),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}