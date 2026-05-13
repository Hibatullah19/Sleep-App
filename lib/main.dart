import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sleepapp/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WelcomePage());
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(fit: BoxFit.cover,
            image: AssetImage("assets/background2.jpeg"),
         )
         ),
         child: Center(child: Column(children: [
          Spacer(),
          Text("Welcome to Sleep",
          style: GoogleFonts.poppins(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),),
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Text("Explore the new king of sleep. It uses sounds and visualizations to create perfect conditions for refreshing sleep.",
             textAlign: TextAlign.center,
             style: TextStyle(
              fontSize: 17,
              color: Color(0xffEBEAEC)
             ),
             ),
           ),
           Spacer(),
           
           Align(alignment: Alignment.centerRight,child: 
           Image.asset("assets/birds.png")
           ),
           Spacer(),
           Spacer(),
           ElevatedButton(onPressed: (){
            Navigator.of(context,).pushReplacement(
              MaterialPageRoute(builder: (context)=>HomePage())
            );
           },
           style: ElevatedButton.styleFrom(
            minimumSize: Size(300, 50),
            foregroundColor: Colors.white,
            backgroundColor: Color(0xff8E97FD)
           ),
        
            child: Text("GET STARTED"))
         ],
         ),
         ),
        ),
      )
      
    );
  }
}
