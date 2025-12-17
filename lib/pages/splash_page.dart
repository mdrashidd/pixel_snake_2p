import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final sqSide = width;
    return SafeArea(
      child:  Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.5),
                BlendMode.darken,
              ),
              image: AssetImage('assets/images/BackgroundImage2.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: height*0.15),
                Text(
                  'Pixel Snake 2Player',
                  style: GoogleFonts.pressStart2p(
                    color: AppColors.blue4,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.none,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: height*0.10),
                Image.asset(
                  'assets/images/Logo.png',
                  height: height*0.30,
                  width: height*0.30,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: height*0.10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/homepage');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue4,
                    foregroundColor: AppColors.blue1,
                    elevation: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 62, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                  child: Text(
                    'Start',
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                ),

                SizedBox(height: height*0.05,),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/settingpage');
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue3,
                      foregroundColor: AppColors.blue1,
                      elevation: 10,
                      padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      )
                  ),
                  child: Text(
                    'Setting',
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
    );
  }
}
