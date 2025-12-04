import 'package:flutter/material.dart';
import 'package:fyp_project/constants/colors.dart';
import 'package:fyp_project/constants/style.dart';
import 'package:fyp_project/screens/profile_screen.dart';
import 'package:fyp_project/screens/sign_to_text_screen_01.dart';
import 'package:fyp_project/screens/text_to_sign_translate.dart';

class HomeScreen extends StatelessWidget {
  // Button builder method
  Widget buildButton({
    required IconData leftIcon,
    required IconData rightIcon,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: boxfilcolor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: boxborder, width: 2),
      ),
      child: InkWell(
        onTap: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(leftIcon, color: Colors.blue, size: 50),
                const SizedBox(width: 40),
                const Icon(Icons.arrow_forward, color: Colors.blue, size: 60),
                const SizedBox(width: 40),
                Icon(rightIcon, color: Colors.blue, size: 50),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(
                color: texticonColor,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ Prevent overflow on smaller screens
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row (Logo + Welcome + Profile)
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/AppLogo.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text("Welcome!", style: appbartitlestyle),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfileScreen(),
                          ),
                        );
                      },
                      icon: CircleAvatar(
                        backgroundColor: Colors.blue[100],
                        child: Icon(Icons.person, color: Colors.blue[900]),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Buttons section
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      buildButton(
                        leftIcon: Icons.pan_tool,
                        rightIcon: Icons.text_fields,
                        text: 'Sign to text',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SignToTextTranslateScreen01(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 30),
                      buildButton(
                        leftIcon: Icons.text_fields,
                        rightIcon: Icons.pan_tool,
                        text: 'Text to sign',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TextToSignTranslate(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
