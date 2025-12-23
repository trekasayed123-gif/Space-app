import 'package:flutter/material.dart';
import 'package:space/planet_date.dart';
import 'package:space/planet_details.dart';
import 'date.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  PageController move= PageController();
  PageController move2= PageController();
  int currentIndex = 0;

  void nextPage() {
    move.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeIn,
    );
  }

  void previousPage() {
    move.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E0E0E),

      appBar:
      AppBar(

        leading: Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: const Color(0xffEE403D),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        toolbarHeight: 120,
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [


            Image.asset(
              "asset/image/5562032ac3fef50f2561785f351c47e2abe866b8.jpg",
              fit: BoxFit.cover,
            ),
            Image.asset("asset/image/Rectangle 2.png", fit: BoxFit.cover),
            const Positioned(
              top: 50,
              left: 150,
              child: Text(
                "Explore",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],

        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),





          const Text(
            "Which planet \n would you like to explore?",
            textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              )
          ),

          const SizedBox(height: 30),
          Expanded(
            child: Column(
              children: [

                Expanded(
                  child: PageView.builder(
                    controller: move,
                    itemCount: planets.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      Planet planet = planets[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlanetDetails(planet: planet),
                            ),
                          );
                        },
                        child: Image.asset(
                          planet.image,
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      circleButton(Icons.arrow_back, previousPage),
                      AnimatedBuilder(
                        animation: move,
                        builder: (context, child) {
                          //int currentPage = move.hasClients ? move.page!.round() : 0;
                          return Text(
                            planets[currentIndex].name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          );

                        },
                      ),
                      circleButton(Icons.arrow_forward, nextPage),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // زر Explore
                AnimatedBuilder(
                  animation: move2,
                  builder: (context, child) {
                    int currentPage = move2.hasClients ? move2.page!.round() : 0;
                    Planet planet = planets[currentPage];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PlanetDetails(planet: planet),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        height: 55,
                        decoration: BoxDecoration(
                          color: const Color(0xffEE403D),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Explore ${planet.name}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.arrow_forward, color: Colors.white),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),

        ],
      ),
    );
  }
}

Widget circleButton(IconData icon, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: Color(0xffEE403D),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white),
    ),
  );
}
