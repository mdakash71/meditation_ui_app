import 'package:flutter/material.dart';
import 'package:meditationapp_ui/screen/sign_in.dart';
import 'package:meditationapp_ui/screen/sign_up.dart';

class SignupSigninScreen extends StatelessWidget {
  const SignupSigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset("assets/images/feme.png"),

            //Forground Images
            Positioned(
              top: 160,
              left: 40,
              child: Image.asset(
                "assets/images/foregrount.png",
                height: 242,
                width: 332,
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                SizedBox(height: 51),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Silent",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff3F414E),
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
                        color: Color(0xff3F414E),
                        fontFamily: "Airbnb Cereal App",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 442),
                Text(
                  "We are what we do",
                  style: TextStyle(
                    fontSize: 30,
                    color: Color(0xff3F414E),
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Thousand of people are usign silent moon \n for smalls meditation ",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff3F414E),
                    fontFamily: "HelveticaNeue",
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 78),
                SizedBox(
                  height: 63,
                  width: 374,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(0xff8E97FD),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUp()),
                      );
                    },
                    child: Text(
                      "SIGN UP",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xffF6F1FB),
                        fontFamily: "HelveticaNeue",
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "ALREADY HAVE AN ACCOUNT?",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xff000000),
                        fontFamily: "HelveticaNeue",
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn()),
                      );
                    },
                      child: Text(
                        "LOG IN",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff8E97FD),
                          fontFamily: "HelveticaNeue",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
