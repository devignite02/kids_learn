import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Shape/ShapePage.dart';
import 'package:kids_learn/jsons/BodyJson.dart';
import 'package:kids_learn/main.dart';

import '../Alphabets/Alphabetpage.dart';

class BodypartsPage extends StatefulWidget {
  static const routename = '/BodypartsPage';

  const BodypartsPage({super.key});

  @override
  State<BodypartsPage> createState() => _BodypartsPageState();
}

class _BodypartsPageState extends State<BodypartsPage> {
  bool lodding = false;
  int? selectedIndex = 0;
  BodyParts? bodyParts;
  FlutterTts flutterTts = FlutterTts();
  bool scroll = true;
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    player.setVolume(0.09);
    pageController = PageController(initialPage: 0);

    apigetdata();
  }

  apigetdata() async {
    var apiData = await BodyJson(context).bodyData();
    logger.d("API Data is:$apiData");
    bodyParts = apiData;
    setState(() {});
    flutterTts.speak("${bodyParts!.data!.bodyparts![selectedIndex!].title}");
    lodding = true;
  }

  speakTts(int value) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak("${bodyParts!.data!.bodyparts![value].title}");
      },
    );

    // await Future.delayed(Duration(milliseconds: 200));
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
                CachedNetworkImage(imageUrl: "${bodyParts!.data!.backgroundimage}",fit: BoxFit.fill,),
                Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    onTap: () {
                      player.setVolume(0.9);
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 4.sp, left: 5.sp),
                      child: SizedBox(height: 20.sp,width: 20.sp,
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
                        Expanded(flex: 1,
                          child: GestureDetector(
                              onTap: () {
                                if (scroll) {
                                  pageController.previousPage(
                                      duration:
                                          const Duration(milliseconds: 800),
                                      curve: Curves.linear);
                                }
                              },
                              child: Image.asset("Image/leftbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                              height: 120.sp,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFFF1A615),
                                      width: 5.sp),
                                  borderRadius: BorderRadius.circular(7.sp),
                                  color: const Color(0xf7ffffff)),
                              child: PageView.builder(
                                physics: scroll
                                    ? const BouncingScrollPhysics()
                                    : const NeverScrollableScrollPhysics(),
                                controller: pageController,
                                itemCount:
                                    bodyParts!.data!.bodyparts!.length,
                                onPageChanged: (value) {
                                  player1
                                      .setAsset("Audio/Notification.mp3");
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
                                          MainAxisAlignment.center,
                                      children: [
                                        bodyParts!
                                            .data!
                                            .bodyparts![
                                        selectedIndex!]
                                            .title ==
                                            ""
                                            ? const SizedBox.shrink():  Expanded(
                                          child: Center(
                                            child:
                                              Text(
                                                    "${bodyParts!.data!.bodyparts![selectedIndex!].title}",
                                                    style:
                                                        GoogleFonts.tillana(
                                                      letterSpacing: 1.sp,
                                                      textStyle:
                                                          Theme.of(context)
                                                              .textTheme
                                                              .bodyLarge,
                                                      color: const Color(
                                                          0xff331D2C),
                                                      fontSize: 25.sp,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Center(
                                            child: CachedNetworkImage(
                                              imageUrl:
                                                  "${bodyParts!.data!.bodyparts![selectedIndex!].bodyimage}",fit: BoxFit.fill,

                                            ),
                                          ),
                                        ),
                                      ]);
                                },
                              )),
                        ),
                        Expanded(flex: 1,
                          child: GestureDetector(
                              onTap: () {
                                if (scroll) {
                                  pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 800),
                                      curve: Curves.linear);
                                }
                              },
                              child: Image.asset("Image/rightbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                        )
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
