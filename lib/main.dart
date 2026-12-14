import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showChat = false;

  // Open User Profile
  void _openUserProfile() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 35,
                child: Icon(Icons.person, size: 40),
              ),
              SizedBox(height: 15),
              Text(
                'Wayne',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('Welcome to My Flutter App!'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Hamburger Navigation
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Center(
                child: Text(
                  'Burger Menu',
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),

            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
            ),
          ],
        ),
      ),

      // App Bar
      appBar: AppBar(
        title: Text('My Flutter App'),
        backgroundColor: const Color.fromARGB(255, 185, 185, 177),
        foregroundColor: const Color.fromARGB(255, 245, 245, 245),

        // User Profile Icon (Top-Right)
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              size: 28,
            ),
            tooltip: 'User Profile',
            onPressed: _openUserProfile,
          ),
        ],
      ),

      // Chat Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 117, 153, 204),
        child: Icon(
          Icons.chat,
          color: const Color.fromARGB(255, 19, 69, 140),
        ),
        onPressed: () {
          setState(() {
            showChat = !showChat;
          });
        },
      ),

      // Main Screen
      body: Stack(
        children: [
          Center(
            child: Text(
              '"Welcome!"',
              style: TextStyle(fontSize: 22),
            ),
          ),

          // Chat Popup
          if (showChat)
            Positioned(
              top: 250,
              right: 90,
              child: Container(
                width: 250,
                height: 350,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 253, 253),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 232, 232, 232),
                      blurRadius: 8,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Chats',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        IconButton(
                          icon: Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              showChat = false;
                            });
                          },
                        ),
                      ],
                    ),

                    Divider(),

                    ListTile(
                      leading: CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: Text('Kaizer'),
                      subtitle: Text('Hello there!'),
                    ),

                    ListTile(
                      leading: CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: Text('Dennis Kim'),
                      subtitle: Text('Hi there Good Morning!'),
                    ),

                    ListTile(
                      leading: CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: Text('Sierra Kane'),
                      subtitle: Text('Good morning!'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
