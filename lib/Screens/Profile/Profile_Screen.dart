import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> imageUrls = [
    'https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/1108099/pexels-photo-1108099.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/3225517/pexels-photo-3225517.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/20787/pexels-photo-20787.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/247322/pexels-photo-247322.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/736230/pexels-photo-736230.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/730432/pexels-photo-730432.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/356378/pexels-photo-356378.jpeg?auto=compress&cs=tinysrgb&w=600',
    'https://images.pexels.com/photos/773337/pexels-photo-773337.jpeg?auto=compress&cs=tinysrgb&w=600',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock, color: Colors.white, size: 18),
            SizedBox(width: 8),
            Text(
              "Sujal_dave",
              style: TextStyle(fontSize: 16, color: Color(0xFFF9F9F9)),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text('54', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text('Posts', style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                        Column(
                          children: [
                            Text('834', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text('Followers', style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                        Column(
                          children: [
                            Text('162', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text('Following', style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text('Sujal Dave', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('Digital goodies designer @pixsellz', style: TextStyle(color: Colors.white)),
              Text('Everything is designed.', style: TextStyle(color: Colors.white)),
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                  ),
                  child: Text('Edit Profile', style: TextStyle(color: Colors.white)),
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(radius: 24, backgroundColor: Colors.white),
                  CircleAvatar(radius: 24, backgroundColor: Colors.white),
                  CircleAvatar(radius: 24, backgroundColor: Colors.white),
                  CircleAvatar(radius: 24, backgroundColor: Colors.white),
                ],
              ),
              SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
                children: imageUrls.map((url) {
                  return Image.network(url, fit: BoxFit.cover);
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}