import 'package:flutter/material.dart';
import 'package:meditationapp_ui/screen/course_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //================= Bottom Navigation =================
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF8E97FD),
        unselectedItemColor: const Color(0xFF3F414E).withOpacity(0.4),
        currentIndex: 0,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: "Sleep",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement_outlined),
            label: "Meditate",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note_outlined),
            label: "Music",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Akash",
          ),
        ],
      ),

      //================= Body =================
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //================= Logo =================
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Silent",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontFamily: "Airbnb Cereal App",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Image.asset("assets/images/daimond.png", height: 20),
                    const SizedBox(width: 5),
                    Text(
                      "Moon",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontFamily: "Airbnb Cereal App",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              //================= Greeting =================
              const Text(
                "Good Morning, Akash",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF3F414E),
                ),
              ),
              const Text(
                "We wish you have a good day",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                  color: Color(0xFF3F414E),
                ),
              ),
              const SizedBox(height: 25),

              //================= Top Cards =================
              Row(
                children: [
                  Expanded(
                    child: _buildCard(
                      context: context,
                      title: "Basic",
                      subtitle: "COURSE",
                      color: const Color(0xFF8E97FD),
                      image: "assets/images/basic.png",
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildCard(
                      context: context,
                      title: "Relaxation",
                      subtitle: "MUSIC",
                      color: const Color(0xFFFFCF86),
                      image: "assets/images/relax.png",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              //================= Daily Thought =================
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF3F414E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Daily Thought",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Meditation • 3-10 min",
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.play_arrow, color: Color(0xFF3F414E)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              //================= Recommended Section =================
              const Text(
                "Recommended for you",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3F414E),
                ),
              ),
              const SizedBox(height: 20),

              //================= Horizontal Scroll =================
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _recommendedCard("Focus", "assets/images/focus.png"),
                    _recommendedCard("Happiness", "assets/images/happy.png"),
                    _recommendedCard("Focus", "assets/images/focus.png"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //================= Helper Widgets =================
  Widget _buildCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color color,
    required String image,
  }) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          //====== Background Image (top-right corner) ======
          Positioned(
            right: 0,
            top: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
              ),
              child: Image.asset(
                image,
                height: 110,
                width: 110,
                fit: BoxFit.cover,
              ),
            ),
          ),

          //====== Texts and Button ======
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const Spacer(),
                Text(
                  "3-10 MIN",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CourseDetails(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                  ),
                  child: const Text(
                    "START",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _recommendedCard(String title, String image) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3F414E),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Meditation • 3-10 min",
                  style: TextStyle(fontSize: 12, color: Color(0xFF3F414E)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
