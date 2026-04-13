import 'package:flutter/material.dart';

void main() {
  runApp(SocialApp());
}

class SocialApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> posts = [
    {
      "user": "john_doe",
      "image": "https://picsum.photos/400/300",
      "liked": false,
    },
    {"user": "emma", "image": "https://picsum.photos/401/300", "liked": false},
  ];

  final postController = TextEditingController();

  void addPost() {
    if (postController.text.isEmpty) return;

    setState(() {
      posts.insert(0, {
        "user": "you",
        "image": "https://picsum.photos/402/300",
        "liked": false,
      });
      postController.clear();
    });
  }

  void toggleLike(int index) {
    setState(() {
      posts[index]["liked"] = !posts[index]["liked"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// AppBar
      appBar: AppBar(
        title: Text("Social App"),
        centerTitle: true,
        actions: [Icon(Icons.notifications_none), SizedBox(width: 10)],
      ),

      body: Column(
        children: [
          /// Add Post
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: postController,
                    decoration: InputDecoration(
                      hintText: "What's on your mind?",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: addPost, child: Text("Post")),
              ],
            ),
          ),

          /// Stories
          Container(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(8, (index) {
                return Padding(
                  padding: EdgeInsets.all(8),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/men/$index.jpg",
                    ),
                  ),
                );
              }),
            ),
          ),

          Divider(),

          /// Feed
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// User
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            "https://randomuser.me/api/portraits/men/5.jpg",
                          ),
                        ),
                        title: Text(posts[index]["user"]),
                        trailing: Icon(Icons.more_vert),
                      ),

                      /// Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(posts[index]["image"]),
                      ),

                      /// Actions
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              posts[index]["liked"]
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: posts[index]["liked"] ? Colors.red : null,
                            ),
                            onPressed: () => toggleLike(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.comment),
                            onPressed: () {},
                          ),
                          IconButton(icon: Icon(Icons.share), onPressed: () {}),
                        ],
                      ),

                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("Liked by others"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
