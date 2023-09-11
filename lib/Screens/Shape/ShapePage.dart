import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Alphabets/Alphabetpage.dart';
import 'package:kids_learn/jsons/ShapeJson.dart';
import 'package:logger/logger.dart';

import '../../main.dart';

final logger = Logger();

class ShapePage extends StatefulWidget {
  static const routename = '/ShapePage';

  const ShapePage({super.key});

  @override
  State<ShapePage> createState() => _ShapePageState();
}

class _ShapePageState extends State<ShapePage> {
  Shape? shapedatalist;

  bool loding = false;
  int? selectedIndex = 0;
  PageController pageController = PageController();
  FlutterTts flutterTts = FlutterTts();
  bool scroll = true;

  speakTts(int value) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak("${shapedatalist!.data!.shapes![value].shapename}");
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
    apidata();
  }

  apidata() async {
    var apiData = await ShapeJson(context).shapeData();
    shapedatalist = apiData;
    flutterTts
        .speak("${shapedatalist!.data!.shapes![selectedIndex!].shapename}");

    setState(() {});
    loding = true;
  }

  @override
  Widget build(BuildContext context) {
    return loding
        ? Scaffold(
            body: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: "${shapedatalist!.data!.backgroundimage}",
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
                    child:SizedBox(height: 20.sp,width: 20.sp,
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
                          child: Image.asset("Image/leftbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                      Container(
                          height: 120.sp,
                          width: 240.sp,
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
                            itemCount: shapedatalist!.data!.shapes!.length,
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
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 2.sp,top: 2.sp,bottom: 2.sp),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${shapedatalist!.data!.shapes![selectedIndex!].image}",fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Center(
                                        child: Text(
                                            "${shapedatalist!.data!.shapes![selectedIndex!].shapename}",
                                            style: TextStyle(
                                                fontSize: 20.sp,
                                                fontWeight: FontWeight.w900)),
                                      ),
                                    )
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
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    "Image/shape3.png",
                    width: 60.sp,
                    height: 55.sp,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(
                    width: 20.sp,
                  ),
                  Row(
                    children: [
                      Image.asset(
                        "Image/shape2.png",
                        width: 62.sp,
                        height: 55.sp,
                        fit: BoxFit.fill,
                      ),
                      Image.asset(
                        "Image/shape11.png",
                        width: 60.sp,
                        height: 55.sp,
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ))
        : const Center(child: CircularProgressIndicator());
  }
}
