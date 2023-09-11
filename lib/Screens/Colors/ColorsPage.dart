import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Alphabets/Alphabetpage.dart';
import 'package:kids_learn/jsons/Colorsjson.dart';
import 'package:kids_learn/main.dart';

import '../Shape/ShapePage.dart';

class ColorsPage extends StatefulWidget {
  static const routename = '/ColorsPage';

  const ColorsPage({super.key});

  @override
  State<ColorsPage> createState() => _ColorsPageState();
}

class _ColorsPageState extends State<ColorsPage> {
  bool lodding = false;
  int? selectedIndex = 0;
  Colorsdata? colorData;
  bool scroll = true;
  FlutterTts flutterTts = FlutterTts();
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    player.setVolume(0.09);
    pageController = PageController(initialPage: 0);
    apigetdata();
  }

  apigetdata() async {
    var apiData = await Colorsjson(context).colorData();
    logger.d("API Data is:$apiData");
    colorData = apiData;
    flutterTts.speak("${colorData!.data!.colors![selectedIndex!].title}");
    setState(() {});
    lodding = true;
  }

  speakTts(int value) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak("${colorData!.data!.colors![value].title}");
      },
    );
    // await Future.delayed(Duration(milliseconds: 800));
    setState(() {
      scroll = !scroll;
    });

    logger.i("scroll==>$scroll");
  }

  @override
  Widget build(BuildContext context) {
    return lodding
        ? Scaffold(
            body: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: "${colorData!.data!.backgroundimage}",
                fit: BoxFit.fill,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () {
                    player.setVolume(0.9);
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 4.sp, left: 5.sp),
                    child: Image.asset(
                      "Image/canclebtn.png",
                      fit: BoxFit.fill,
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
                          child: Image.asset("Image/leftbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                      Container(
                          height: 120.sp,
                          width: 260.sp,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: const Color(0xFFF1A615), width: 5.sp),
                              borderRadius: BorderRadius.circular(7.sp),
                              color: const Color(0xFFE4EFE7)),
                          child: PageView.builder(
                            controller: pageController,
                            physics: scroll
                                ? const BouncingScrollPhysics()
                                : const NeverScrollableScrollPhysics(),
                            itemCount: colorData!.data!.colors!.length,
                            onPageChanged: (value) {
                              player1.setAsset("Audio/Notification.mp3");
                              logger.d("Index is:$value");
                              selectedIndex = value;
                              scroll = !scroll;
                              setState(() {});
                              box.read("popaudio") == false
                                  ? player1.stop().then((value) {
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
                                    Expanded(
                                      child: Center(
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${colorData!.data!.colors![selectedIndex!].colorimage}",fit: BoxFit.fill,
                                          height: 90.sp,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Center(
                                        child: Text(
                                          "${colorData!.data!.colors![selectedIndex!].title}",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 25.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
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
                          child: Image.asset("Image/rightbtn.png",fit: BoxFit.fitHeight,height: 30.sp,))
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 90.sp,
                  ),
                  Image.asset(
                    "Image/a4.png",
                    // width: 60.sp,
                    height: 55.sp,
                    fit: BoxFit.fill,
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
