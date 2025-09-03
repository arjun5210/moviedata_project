import 'package:animate_do/animate_do.dart';
import 'package:face2project/views/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class appimage extends StatefulWidget {
  appimage({super.key});

  @override
  State<appimage> createState() => _appimageState();
}

class _appimageState extends State<appimage> {
  @override
  void initState() {
    // TODO: implement initState
    movetonextscreen();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Bounce(
              duration: const Duration(seconds: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Movie Mania",
                    style: GoogleFonts.manrope(
                      color: Colors.red,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 20),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return firstpage();
                          },
                        ),
                      );
                    },
                    child: Container(
                      child: Image.network(
                        'https://cdn.pixabay.com/photo/2022/04/08/16/37/playback-icon-7119874_1280.png',
                        width: 50,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  movetonextscreen() async {
    await Future.delayed(Duration(seconds: 3));
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return firstpage();
        },
      ),
    );
  }
}
