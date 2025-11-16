import 'package:flutter/material.dart';

import 'package:insta_clone/Widgets/uihelper.dart';

import '../Messages/Meassage_Screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
var arrContent = [
  {
    'img': 'https://randomuser.me/api/portraits/men/1.jpg',
    'name': 'John'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/2.jpg',
    'name': 'Emma'
  },
  {
    'img': 'https://randomuser.me/api/portraits/men/3.jpg',
    'name': 'Michael'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/4.jpg',
    'name': 'Sophia'
  },
  {
    'img': 'https://randomuser.me/api/portraits/men/5.jpg',
    'name': 'David'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/2.jpg',
    'name': 'Emma'
  },
  {
    'img': 'https://randomuser.me/api/portraits/men/1.jpg',
    'name': 'John'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/2.jpg',
    'name': 'Emma'
  },
  {
    'img': 'https://randomuser.me/api/portraits/men/3.jpg',
    'name': 'Michael'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/4.jpg',
    'name': 'Sophia'
  },
  {
    'img': 'https://randomuser.me/api/portraits/men/5.jpg',
    'name': 'David'
  },
  {
    'img': 'https://randomuser.me/api/portraits/women/2.jpg',
    'name': 'Emma'
  },
];





class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 88,
        backgroundColor: Colors.black54,
        leading: IconButton(
          icon: Icon(Icons.camera_alt_outlined, size: 28),
          onPressed: () {},
        ),
        title: Text(
          'Instagram',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border, size: 28),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MessageScreen(), // your target screen
                ),
              );
            },

            icon: Icon(Icons.send_outlined, size: 28),
          ),
        ],
      ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 🔹 Stories Section (Horizontal ListView)
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: arrContent.length,
                  itemBuilder: (context, index) {
                    final item = arrContent[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(item['img']!),
                          ),
                          const SizedBox(height: 4),
                          Text(item['name']!),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // 🔹 Container below the ListView
              Container(
                height:54,
                width: double.infinity,
                color: Colors.black12,
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 17,
                    backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/men/32.jpg",
                    ),
                  ),
                  title: Text("Jaousa_I",style: TextStyle(fontSize: 13,color: Color(0XFFF9F9F9)),),
                   subtitle: Text("Tokyo,Japan",style: TextStyle(fontSize: 11,color: Color(0XFFF9F9F9)),),
                  trailing: Icon(Icons.more_horiz)
                  ,
                ),
              ),
              SizedBox(height: 3,),
              Container(
                clipBehavior: Clip.antiAlias,
                height: 375,
                width: double.infinity,
                decoration: BoxDecoration(),
                child:
                UiHelper.CustomImage(imgurl: 'Rectangle.png' ),
              ),
             SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite_border, color: Colors.white, size: 28),
                      SizedBox(width: 20),
                      Icon(Icons.mode_comment_outlined, color: Colors.white, size: 28),
                      SizedBox(width: 20),
                      Icon(Icons.send_outlined, color: Colors.white, size: 28),
                    ],
                  ),
                  Icon(Icons.bookmark_border, color: Colors.white, size: 28),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(width: 15),
                  UiHelper.CustomImage(imgurl: 'Oval.png'),
                  SizedBox(width: 10),
                  Text("Liked by sujal_dave and 44,686 others",style: TextStyle(fontSize: 13,color: Color(0xFFF9F9F9)
                  ),),
                ],),
              Row(children: [
                SizedBox(width: 20),
                Text("sujal_dave",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                Text(" The game in Japan was amazing ",style: TextStyle(fontSize: 13),)
              ],),




            ],
          ),
        ),

    );
  }
}
