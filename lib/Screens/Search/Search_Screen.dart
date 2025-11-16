import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  var arrContent = [
    {'img': 'https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/1108099/pexels-photo-1108099.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/34950/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/459225/pexels-photo-459225.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/127028/pexels-photo-127028.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/3225517/pexels-photo-3225517.jpeg?auto=compress&cs=tinysrgb&w=600'},


    {'img': 'https://images.pexels.com/photos/459225/pexels-photo-459225.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/127028/pexels-photo-127028.jpeg?auto=compress&cs=tinysrgb&w=600'},

    {'img': 'https://images.pexels.com/photos/21264/pexels-photo-21264.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/210186/pexels-photo-210186.jpeg?auto=compress&cs=tinysrgb&w=600'},

    {'img': 'https://images.pexels.com/photos/356378/pexels-photo-356378.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/459225/pexels-photo-459225.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/773337/pexels-photo-773337.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/290817/pexels-photo-290817.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/169677/pexels-photo-169677.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/149934/pexels-photo-149934.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/143876/pexels-photo-143876.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/1118873/pexels-photo-1118873.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/1402787/pexels-photo-1402787.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/210186/pexels-photo-210186.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/34950/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/1181690/pexels-photo-1181690.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/165666/pexels-photo-165666.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/735583/pexels-photo-735583.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/1462932/pexels-photo-1462932.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/158471/pexels-photo-158471.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/814499/pexels-photo-814499.jpeg?auto=compress&cs=tinysrgb&w=600'},
    {'img': 'https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg?auto=compress&cs=tinysrgb&w=600'},
  ];



  var buttonList = [
    {'icon': 'Shop.png', 'text': 'Shop'},
    {'icon': 'Shop.png', 'text': 'IGTV'},
    {'icon': null, 'text': 'IGTV'},
    {'icon': null, 'text': 'IGTV'},
    {'icon': null, 'text': 'IGTV'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Search Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        controller: searchController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search, color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Live icon placeholder
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.live_tv, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Buttons Row
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: buttonList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  var btn = buttonList[index];
                  return Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white54),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (btn['icon'] != null)
                          Container(
                            height: 16,
                            width: 16,
                            margin: const EdgeInsets.only(right: 5),
                            color: Colors.grey, // placeholder for icon
                          ),
                        Text(
                          btn['text']!,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            // Grid of images
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4.0,
                  crossAxisSpacing: 4.0,
                  childAspectRatio: 1.0,
                ),
                itemCount: arrContent.length,
                itemBuilder: (context, index) {
                  var item = arrContent[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      item['img'].toString(),
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
