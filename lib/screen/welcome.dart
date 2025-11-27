import 'package:flutter/material.dart';
import 'package:meditationapp_ui/screen/choose_topic.dart';
import 'package:meditationapp_ui/screen/reminders.dart';


class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/welcome.png"),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Silent",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xffffffff),
                    fontFamily: "Airbnb Cereal App",
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 5),
                Image.asset("assets/images/daimond.png"),
                SizedBox(width: 5),
                Text(
                  "Moon",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xffffffff),
                    fontFamily: "Airbnb Cereal App",
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 75,),

            Text(
              "Hi Akash, Welcome",
              style: TextStyle(
                fontSize: 30,
                color: Color(0xffFFECCC),
                fontFamily: "Airbnb Cereal App",
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              "to Silent Moon",
              style: TextStyle(
                fontSize: 30,
                color: Color(0xffFFECCC),
                fontFamily: "Airbnb Cereal App",
                fontWeight: FontWeight.w300,
              ),
            ),
            SizedBox(height: 15,),
            Text(
              "Explore the app, Find some peace of mind to\n prepare for meditation.",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xffFFECCC),
                fontFamily: "Airbnb Cereal App",
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 438,),

            SizedBox(
              height: 63,
              width: 374,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Color(0xffEBEAEC),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Reminders()),
                  );
                },
                child: Text(
                  "GET STARTED",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff3F414E),
                    fontFamily: "HelveticaNeue",
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
