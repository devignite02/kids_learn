import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Shape/ShapePage.dart';
import 'package:kids_learn/jsons/Fruitsjson.dart';
import 'package:kids_learn/main.dart';

import '../Alphabets/Alphabetpage.dart';

class FruitsPage extends StatefulWidget {
  static const routename = '/FruitsPage';

  const FruitsPage({super.key});

  @override
  State<FruitsPage> createState() => _FruitsPageState();
}

class _FruitsPageState extends State<FruitsPage> {
  Fruit? fruitdatalist;
  FlutterTts flutterTts = FlutterTts();
  bool scroll = true;

  bool loding = false;
  int? selectedIndex = 0;
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    player.setVolume(0.09);
    pageController = PageController(initialPage: 0);
    apidata();
  }

  apidata() async {
    var apiData = await Fruitsjson(context).fruitData();
    fruitdatalist = apiData;
    flutterTts.speak("${fruitdatalist!.data!.fruits![selectedIndex!].title}");
    setState(() {});
    loding = true;
  }

  speakTts(int value) async {
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak("${fruitdatalist!.data!.fruits![value].title}");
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
    return loding
        ? Scaffold(
            body: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                  imageUrl: "${fruitdatalist!.data!.backgroundimage}",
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
                            itemCount: fruitdatalist!.data!.fruits!.length,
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
                                      child: Center(
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${fruitdatalist!.data!.fruits![selectedIndex!].fruitimage}",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Center(
                                        child: Text(
                                            "${fruitdatalist!.data!.fruits![selectedIndex!].title}",
                                            style: TextStyle(
                                                fontSize: 16.sp,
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
                    height: 50.sp,
                    fit: BoxFit.fill,
                  ),
                  Row(
                    children: [
                      Image.asset(
                        "Image/shape2.png",
                        width: 60.sp,
                        height: 50.sp,
                        fit: BoxFit.fill,
                      ),
                      Image.asset(
                        "Image/shape11.png",
                        width: 60.sp,
                        height: 50.sp,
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
