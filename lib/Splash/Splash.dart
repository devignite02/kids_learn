import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nextpage();
  }

  nextpage() {
    Future.delayed(const Duration(milliseconds: 1000)).then((value) {
      return Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) {
          return const GamesCategoryPage();
        },
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
          child: Text(
        "SplashScreen",
        style: TextStyle(color: Colors.white, fontSize: 40.sp),
      )),
    );
  }
}
