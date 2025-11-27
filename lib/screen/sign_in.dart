import 'package:flutter/material.dart';
import 'package:meditationapp_ui/screen/welcome.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset("assets/images/desing.png"),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: Image.asset("assets/images/iconback.png"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  Center(
                    child: Text(
                      "Welcome Back!",
                      style: TextStyle(
                        fontSize: 28,
                        color: Color(0xff3F414E),
                        fontFamily: "Airbnb Cereal App",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(height: 33),

                  SizedBox(
                    height: 63,
                    width: 374,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Color(0xff7583CA),
                      ),
                      icon: Icon(Icons.facebook, size: 35),
                      onPressed: () {},
                      label: Text(
                        "CONTINUE WITH FACEBOOK",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xffF6F1FB),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 123),
                  Text(
                    "OR LOG IN WITH EMAIL",

                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xffA1A4B2),
                      fontFamily: "Airbnb Cereal App",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 40),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Email address",
                      hintStyle: TextStyle(color: Color(0xffA1A4B2)),
                      filled: true,
                      fillColor: Color(0xffF2F3F7),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Password",
                      hintStyle: TextStyle(color: Color(0xffA1A4B2)),
                      filled: true,
                      fillColor: Color(0xffF2F3F7),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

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
                          MaterialPageRoute(builder: (context) => Welcome()),
                        );
                      },
                      child: Text("LOG IN"),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xff3F414E),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 104,),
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
                      Text(
                        "SIGN UP",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff8E97FD),
                          fontFamily: "HelveticaNeue",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
