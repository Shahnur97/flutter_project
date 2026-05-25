import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        elevation: 5,
        // centerTitle: true,
        title: Text(
          'My Profile',
          style: GoogleFonts.playwriteAr(
            fontWeight: FontWeight(300),
            color: Colors.white,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Notifications Opened')));
            },
            icon: Icon(Icons.notifications, color: Colors.white),
          ),

          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Search Clicked')));
            },
            icon: Icon(Icons.search, color: Colors.white),
          ),

          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Settings Clicked')));
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/pro-pic.jpg'),
              ),
              accountName: Text('Mohammad Shah Nur'),
              accountEmail: Text('shahnurhussain55@gmail.com'),

              decoration: BoxDecoration(color: Colors.lightBlueAccent),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("H O M E"),
              onTap: () {},
            ),

            ListTile(
              leading: Icon(Icons.person),
              title: Text('P R O F I L E'),
              onTap: () {},
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text('S E T T I N G S'),
              onTap: () {},
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text('A B O U T'),
              onTap: () {},
            ),

            ListTile(
              leading: Icon(Icons.code),
              title: Text('S K I L L S'),
              onTap: () {},
            ),
          ],
        ),
      ),

      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/pro-pic.jpg'),
            ),

            SizedBox(height: 15),
            Text(
              'Mohammad Shah Nur',
              style: GoogleFonts.lobster(
                textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight(300)),
              ),
            ),

            SizedBox(height: 8),
            Text(
              'CSE Student',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),

            SizedBox(height: 5),
            Text(
              'Daffodil Internatinal University',
              style: GoogleFonts.inconsolata(
                textStyle: TextStyle(fontSize: 18),
              ),
            ),

            SizedBox(height: 20),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.code, color: Colors.cyanAccent),
                title: Text('Skill: Flutter Developer'),
              ),
            ),

            SizedBox(height: 25),
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.green),
                title: Text('+88 01867419635'),
              ),
            ),

            SizedBox(height: 10),
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.orange),
                title: Text('shahnurhussain55@gmail.com'),
              ),
            ),

            SizedBox(height: 10),
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.location_on, color: Colors.blue),
                title: Text('Shohiduler Mor, Naogaon, Bangladesh'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
