import 'package:flutter/material.dart';

class ChooseTopic extends StatelessWidget {
  const ChooseTopic({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    final List<Map<String, dynamic>> cardLeft = [
      {
        'Image': 'assets/images/choose_topic/reduce_stress.png',
        'bg_Color': 0xFF8E97FD,
        'title': 'Reduce Stress',
      },
      {
        'Image': 'assets/images/choose_topic/incress_happiness.png',
        'bg_Color': 0xFFFEB18F,
        'title': 'Increase Happiness',
      },
      {
        'Image': 'assets/images/choose_topic/personal_growth.png',
        'bg_Color': 0xFF6CB28E,
        'title': 'Personal Growth',
      },
    ];

    final List<Map<String, dynamic>> cardRight = [
      {
        'Image': 'assets/images/choose_topic/improve_performance.png',
        'bg_Color': 0xFFFA6E5A,
        'title': 'Improve Performance',
      },
      {
        'Image': 'assets/images/choose_topic/reduce_anxiety.png',
        'bg_Color': 0xFFFFCF86,
        'title': 'Reduce Anxiety',
      },
      {
        'Image': 'assets/images/choose_topic/better_sleep.png',
        'bg_Color': 0xFF3F414E,
        'title': 'Better Sleep',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: screenSize.width,
          height: screenSize.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/union.png"),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding:
            const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),

                //========== Title Text ==========
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "What Brings you\n",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF3F414E),
                          height: 1.2,
                        ),
                      ),
                      TextSpan(
                        text: "to Silent Moon?",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          color: Color(0xFF3F414E),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                //========== Subtitle Text ==========
                const Text(
                  "Choose a topic to focus on:",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF3F414E),
                  ),
                ),

                const SizedBox(height: 25),

                //=================== Grid Section ===================
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //========= Left Column =========
                    Expanded(
                      child: Column(
                        children: List.generate(cardLeft.length, (index) {
                          final card = cardLeft[index];
                          bool isBig = index.isEven;
                          return GestureDetector(
                            onTap: () {},
                            child: Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.all(12),
                              height: screenSize.height * (isBig ? 0.26 : 0.22),
                              decoration: BoxDecoration(
                                color: Color(card['bg_Color']),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Image.asset(
                                      card['Image'],
                                      fit: BoxFit.contain,
                                      height: 120,
                                      width: double.infinity,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 15,
                                    left: 10,
                                    child: Text(
                                      card['title'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black26,
                                            offset: Offset(1, 1),
                                            blurRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    //========= Right Column =========
                    Expanded(
                      child: Column(
                        children: List.generate(cardRight.length, (index) {
                          final card = cardRight[index];
                          bool isBig = index.isOdd;
                          return GestureDetector(
                            onTap: () {},
                            child: Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.all(12),
                              height: screenSize.height * (isBig ? 0.26 : 0.22),
                              decoration: BoxDecoration(
                                color: Color(card['bg_Color']),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Image.asset(
                                      card['Image'],
                                      fit: BoxFit.contain,
                                      height: 120,
                                      width: double.infinity,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 15,
                                    left: 10,
                                    child: Text(
                                      card['title'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black26,
                                            offset: Offset(1, 1),
                                            blurRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
