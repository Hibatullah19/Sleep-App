
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sleepapp/on_station.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage("assets/background1.jpeg"),
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                Text(
                  "Sleep Stories",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Soothing bedtime stories to help you fall into a deep and natural sleep.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Color(0xffEBEAEC)),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  height: 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 75,
                              width: 75,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: const Color(0xff98A1BD),
                              ),
                              child: Center(child: Image.asset(images[index])),
                            ),
                          ),

                          Text(
                            titles[index],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffE6E7F2),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: 373.3,
                  height: 233,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage("assets/landscape.png"),
                    ),
                  ),

                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 55),
                        child: Text(
                          "The Ocean Moon",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffFFE7BF),
                          ),
                        ),
                      ),

                      Text(
                        "Non-stop 8-hour mixes of our most popular sleep audio",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          color: Color(0xffF9F9FF),
                        ),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => OnStation(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(70.2, 35.06),
                          foregroundColor: Colors.black,
                          backgroundColor: Colors.white,
                        ),
                        child: Text("START"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  height: 500,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: image.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (cotext, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(image[index]),
                            Text(
                              names[index],
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            Text(
                              min[index],
                              textAlign: TextAlign.right,
                              style: TextStyle(
                               color: Color(0xff98A1BD),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type:BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        backgroundColor: Color(0xff03174D),
        selectedItemColor:Color(0xff98A1BD),     
       unselectedItemColor: Colors.white,
        currentIndex: 0,

        items: [BottomNavigationBarItem(
        
        icon: Icon(Icons.home),
        label: "Home"),

        BottomNavigationBarItem(
        
        icon:Image.asset("assets/bar1.png",
        width:25,
        height:25,
        ),
        label: "Sleep"),

        BottomNavigationBarItem(
        
        icon:Image.asset("assets/bar2.png",
        width:25,
        height:25,
        ),
        label: "Meditate"),

        BottomNavigationBarItem(
        
        icon:Image.asset("assets/bar3.png",
        width:25,
        height:25,
        ),
        label: "Music"),

        BottomNavigationBarItem(
        
        icon:Image.asset("assets/bar4.png",
        width:25,
        height:25,
        ),
        label: "Afsar"),



         ],
       
        ),
    );
  }
}

// Data
List<String> images = [
  'assets/img1.png',
  'assets/img2.png',
  'assets/img3.png',
  'assets/img4.png',
  'assets/img5.png',
];

List<String> titles = ['All', 'My', 'Anxious', 'Sleep', 'Kids'];
List image = [
  'assets/Mask1.png',
  'assets/Mask2.png',
  'assets/Mask3.png',
  'assets/Mask4.png',
];
List names = ['Night Island', 'Sweet Sleep', 'Good Night', 'Moon Clouds'];
List min = [
  '45 MIN . SLEEP MUSIC',
  '45 MIN . SLEEP MUSIC',
  '45 MIN . SLEEP MUSIC',
  '45 MIN . SLEEP MUSIC',
];
