import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Alphabets/Alphabetpage.dart';
import 'package:kids_learn/Screens/Shape/ShapePage.dart';
import 'package:kids_learn/jsons/Vegetablejson.dart';
import 'package:kids_learn/main.dart';

class Vegetablepage extends StatefulWidget {
  static const routename = '/Vegetablepage';

  const Vegetablepage({super.key});

  @override
  State<Vegetablepage> createState() => _VegetablepageState();
}

class _VegetablepageState extends State<Vegetablepage> {
  bool lodding = false;
  int? selectedIndex = 0;
  Vegetable? vegetable;
  PageController pageController = PageController();
  bool scroll = true;

  FlutterTts flutterTts = FlutterTts();

  speakTts(int value) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak("${vegetable!.data!.vAGETABLES![value].title}");
      },
    );
    // await Future.delayed(Duration(milliseconds: 800));
    setState(() {
      scroll = !scroll;
    });

    logger.i("scroll==>$scroll");
  }

  @override
  void initState() {
    super.initState();
    player.setVolume(0.09);
    pageController = PageController(initialPage: 0);
    apigetdata();
  }

  apigetdata() async {
    var apiData = await Vegetablejson(context).vegetableData();
    logger.d("API Data is:$apiData");
    vegetable = apiData;
    setState(() {});
    flutterTts.speak("${vegetable!.data!.vAGETABLES![selectedIndex!].title}");
    lodding = true;
  }

  @override
  Widget build(BuildContext context) {
    return lodding
        ? Scaffold(
            body: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                  imageUrl: "${vegetable!.data!.backgroundimage}",
                  fit: BoxFit.fill),
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () {
                    player.setVolume(0.9);
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 4.sp, left: 5.sp),
                    child: SizedBox(
                      height: 20.sp,
                      width: 20.sp,
                      child: Image.asset(
                        "Image/canclebtn.png",
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                          onTap: () {
                            if (scroll) {
                              // await flutterTts.awaitSpeakCompletion(true);
                              pageController.previousPage(
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.linear);
                            }
                          },
                          child: Image.asset(
                            "Image/leftbtn.png",
                            fit: BoxFit.fitHeight,
                            height: 30.sp,
                          )),
                      Container(
                          height: 120.sp,
                          width: 260.sp,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: const Color(0xFFF1A615), width: 5.sp),
                              borderRadius: BorderRadius.circular(7.sp),
                              color: const Color(0xf7ffffff)),
                          child: PageView.builder(
                            controller: pageController,
                            physics: scroll
                                ? const BouncingScrollPhysics()
                                : const NeverScrollableScrollPhysics(),
                            itemCount: vegetable!.data!.vAGETABLES!.length,
                            onPageChanged: (value) {
                              player1.setAsset("Audio/Notification.mp3");
                              logger.d("Index is:$value");
                              selectedIndex = value;
                              scroll = !scroll;
                              setState(() {});
                              box.read("popaudio") == false
                                  ? player1.pause().then((value) {
                                      speakTts(selectedIndex!);
                                    })
                                  : player1.play().then((value) {
                                      speakTts(selectedIndex!);
                                    });
                            },
                            itemBuilder: (context, index) {
                              return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(flex:2,
                                      child: Center(
                                        child: Text(
                                          "${vegetable!.data!.vAGETABLES![selectedIndex!].title}",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: CachedNetworkImage(
                                        fit: BoxFit.fill,
                                        imageUrl:
                                            "${vegetable! .data!.vAGETABLES![selectedIndex!].vegetableimage}", height: 90.sp,
                                      ),
                                    ),
                                  ]);
                            },
                          )),
                      GestureDetector(
                          onTap: () {
                            if (scroll) {
                              pageController.nextPage(
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.linear);
                            }
                          },
                          child: Image.asset(
                            "Image/rightbtn.png",
                            fit: BoxFit.fitHeight,
                            height: 30.sp,
                          ))
                    ],
                  ),
                ],
              ),
            ],
          ))
        : const Center(
            child: CircularProgressIndicator(),
          );
  }
}
