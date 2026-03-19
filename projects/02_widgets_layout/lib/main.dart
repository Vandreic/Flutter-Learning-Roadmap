import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Widgets Layout',
      // App-wide theme and color scheme
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        // Main layout: vertical stack of profile, name, and content sections
        body: Column(
          children: [
            // Profile section: grey header area with circular photo placeholder
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(color: Colors.grey[400]),
              child: Container(
                // Circular profile photo placeholder (200x200)
                margin: EdgeInsets.only(top: 50),
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text(
                    "Profile Photo",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            // Name section: bar displaying the user's full name
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(color: Colors.grey[500]),
              child: Center(
                child: Text(
                  "Firstname Lastname",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            // Main content area: padded section containing info, contact, and about
            Container(
              padding: EdgeInsets.only(
                left: 40,
                right: 40,
                top: 20,
                bottom: 20,
              ),
              decoration: BoxDecoration(color: Colors.grey[400]),
              child: Column(
                children: [
                  // Info section: Age, Role(s), and Location in label-value rows
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.grey[500]),
                    child: Column(
                      children: [
                        // Age row: label + value
                        Row(
                          children: [
                            Text(
                              "Age: ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("26", style: TextStyle(fontSize: 16)),
                          ],
                        ),
                        // Role(s) row: label + value
                        Row(
                          children: [
                            Text(
                              "Role(s): ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Entrepreneur & Developer",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        // Location row: label + value
                        Row(
                          children: [
                            Text(
                              "Location: ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "City, Country",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Contact section: title + social/media icons in a row
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[500]),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Contact",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Social/media icon row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.people),
                        Icon(Icons.email),
                        Icon(Icons.chat_bubble),
                        Icon(Icons.alternate_email),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Vertical spacing between Contact and About Me sections
            SizedBox(height: 20),
            // About Me section: fills remaining space, left-aligned bio text
            Expanded(
              child: Container(
                padding: EdgeInsets.all(10),
                color: Colors.grey[400],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "About Me (Expanded)",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
