import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:kids_learn/GamesCategorys/Homepage.dart';
import 'package:kids_learn/Screens/Shape/ShapePage.dart';
import 'package:kids_learn/jsons/Alphabetjson.dart';
import 'package:kids_learn/main.dart';

final player1 = AudioPlayer();

class Alphabetpage extends StatefulWidget {
  static const routename = '/Alphabetpage';

  const Alphabetpage({super.key});

  @override
  State<Alphabetpage> createState() => _AlphabetpageState();
}

class _AlphabetpageState extends State<Alphabetpage> {
  int? selectedIndex = 0;
  Alphabets? alphabetData;
  bool lodding = false;
  PageController pageController = PageController();
  bool scroll = true;
  FlutterTts flutterTts = FlutterTts();

  speakTts(int value) async {
    await flutterTts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.ambient,
        [IosTextToSpeechAudioCategoryOptions.mixWithOthers],
        IosTextToSpeechAudioMode.voicePrompt);
    await Future.delayed(
      const Duration(milliseconds: 500),
      () {
        flutterTts.speak(
          "${alphabetData!.data!.alphabet![value].title}",
        );
      },
    );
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
    apigetdata().then((value) {
      flutterTts
          .speak("${alphabetData!.data!.alphabet![selectedIndex!].title}");
    });
  }

  Future apigetdata() async {
    var apiData = await Alphabetsjson(context).aplhabet();
    logger.d("API Data is:$apiData");
    alphabetData = apiData;
    setState(() {});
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
                  imageUrl: "${alphabetData!.data!.backgroundimage}",
                  fit: BoxFit.fill),
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () {
                    player.setVolume(0.9);
                    flutterTts.stop();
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
                      Expanded(
                        child: GestureDetector(
                            onTap: () {
                              if (scroll) {
                                pageController.previousPage(
                                    duration: const Duration(milliseconds: 800),
                                    curve: Curves.linear);
                              }
                            },
                            child: Image.asset("Image/leftbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                      ),
                      Expanded(
                        flex: 5,
                        child: Container(
                            height: 130.sp,
                            width: 250.sp,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color(0xFFF1A615),
                                    width: 5.sp),
                                borderRadius: BorderRadius.circular(7.sp),
                                color: const Color(0xf7ffffff)),
                            child: PageView.builder(
                              controller: pageController,
                              physics: scroll
                                  ? const BouncingScrollPhysics()
                                  : const NeverScrollableScrollPhysics(),
                              itemCount: alphabetData!.data!.alphabet!.length,
                              onPageChanged: (value) {
                                player1.setAsset("Audio/Notification.mp3");
                                logger.d("Index is:$value");
                                selectedIndex = value;
                                scroll = !scroll;
                                player1.setVolume(1);

                                logger.i("box.read==>${box.read("popaudio")}");
                                box.read("popaudio") == false
                                    ? player1.stop().then((value) {
                                        speakTts(selectedIndex!);
                                      })
                                    : player1.play().then((value) {
                                        speakTts(selectedIndex!);
                                      });
                                setState(() {});
                              },
                              itemBuilder: (context, index) {
                                return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${alphabetData!.data!.alphabet![selectedIndex!].aplphabetimage}",fit: BoxFit.fill,
                                        ),
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                              "${alphabetData!.data!.alphabet![selectedIndex!].title}",
                                              style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700)),
                                        ),
                                      ),
                                      Expanded(
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${alphabetData!.data!.alphabet![selectedIndex!].image}",fit: BoxFit.fill,
                                        ),
                                      )
                                    ]);
                              },
                            )),
                      ),
                      Expanded(
                        child: GestureDetector(
                            onTap: () {
                              if (scroll) {
                                pageController.nextPage(
                                    duration: const Duration(milliseconds: 800),
                                    curve: Curves.linear);
                              }
                            },
                            child: Image.asset("Image/rightbtn.png",fit: BoxFit.fitHeight,height: 30.sp,)),
                      )
                    ],
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "Image/a1.png",
                    width: 60.sp,
                    height: 55.sp,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(
                    width: 10.sp,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Image.asset(
                        "Image/a3.png",
                        height: 55.sp,
                        fit: BoxFit.fill,
                      ),
                      Image.asset(
                        "Image/a2.png",
                        height: 55.sp,
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 20.sp,
                  ),
                  Image.asset(
                    "Image/a4.png",
                    width: 80.sp,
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
