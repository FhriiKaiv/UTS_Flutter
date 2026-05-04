import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [

            /// HEADER + FOTO
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [

                Container(
                  height: 180,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('images/bg.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Positioned(
                  bottom: -50,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: const CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage('images/profile.jpg'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            /// ===== NAMA =====
            const Text(
              "Fahriadi",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            /// ===== NIM =====
            const Text(
              "NIM: 241011700415", 
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 5),

            /// ===== KELAS =====
            const Text(
              "Kelas: 04SIFP012", 
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// CARD INFO
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 20, horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [

                    Column(
                      children: [
                        Text(
                          "Project",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("UTS Flutter"),
                      ],
                    ),

                    Column(
                      children: [
                        Text(
                          "Status",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("Aktif"),
                      ],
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