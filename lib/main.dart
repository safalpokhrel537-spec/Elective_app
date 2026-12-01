import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ROOT APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentProfile(),
    );
  }
}

// STUDENT PROFILE SCREEN
class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // NAVIGATION DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Center(
                child: Text(
                  'Student Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('My Profile'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.school),
              title: const Text('College'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

          ],
        ),
      ),

      // MAIN SCREEN BODY
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      // TOP SECTION
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [

                          // OPTION MENU
                          Builder(
                            builder: (context) {
                              return IconButton(
                                icon: const Icon(
                                  Icons.menu,
                                  size: 35,
                                  color: Colors.black,
                                ),

                                onPressed: () {
                                  Scaffold.of(context).openDrawer();
                                },
                              );
                            },
                          ),

                          // COLLEGE LOGO
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.blue[100],

                            child: Image.asset(
                              'lib/assets/logo.png',
                              width: 45,
                              height: 45,
                              fit:BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error, color: Colors.red);  
                                },
                            ),
                          ),

                        ],
                      ),

                      // STUDENT PHOTO AND INFORMATION
                      Column(
                        children: [

                          const SizedBox(height: 35),

                          // STUDENT PHOTO
                          CircleAvatar(
                            radius: 65,
                            backgroundColor: Colors.grey[300],

                            child: const Icon(
                              Icons.person,
                              size: 85,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 40),

                          // STUDENT INFORMATION TITLE
                          const Text(
                            "Student Information",

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),

                          const SizedBox(height: 25),

                          // STUDENT DETAILS
                          studentInfo(
                            "Name",
                            "Your Name",
                          ),

                          studentInfo(
                            "Age",
                            "Your Age",
                          ),

                          studentInfo(
                            "Roll No.",
                            "Your Roll Number",
                          ),

                          studentInfo(
                            "Date",
                            "DD/MM/YYYY",
                          ),

                        ],
                      ),

                      // STUDENT SIGNATURE
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 50,
                          bottom: 15,
                        ),

                        child: Align(
                          alignment: Alignment.centerRight,

                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.center,

                            children: [

                              Container(
                                width: 120,
                                height: 1,
                                color: Colors.black,
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                "Student Signature",

                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // STUDENT INFORMATION WIDGET
  Widget studentInfo(String title, String value) {

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 22,
      ),

      child: Row(
        children: [

          // FIELD NAME
          SizedBox(
            width: 105,

            child: Text(
              "$title :",

              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          // FIELD VALUE
          Expanded(
            child: Text(
              value,

              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),

        ],
      ),
    );
  }
}