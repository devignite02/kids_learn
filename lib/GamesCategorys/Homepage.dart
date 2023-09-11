import 'package:auto_size_text/auto_size_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:kids_learn/Screens/Alphabets/Alphabetpage.dart';
import 'package:kids_learn/Screens/Colors/ColorsPage.dart';
import 'package:kids_learn/Screens/Fruits/FruitsPage.dart';
import 'package:kids_learn/Screens/Numbers/Numberspage.dart';
import 'package:kids_learn/Screens/Shape/ShapePage.dart';
import 'package:kids_learn/Screens/Vegetable/Vegetablepage.dart';
import 'package:kids_learn/Screens/bodyparts/BodypartsPage.dart';
import 'package:kids_learn/main.dart';
import 'package:share_plus/share_plus.dart';

final player = AudioPlayer();

class GamesCategoryPage extends StatefulWidget {
  static const routename = '/GamesCategoryPage';

  const GamesCategoryPage({super.key});

  @override
  State<GamesCategoryPage> createState() => _GamesCategoryPageState();
}

class _GamesCategoryPageState extends State<GamesCategoryPage> {
  final _fromTop = true;
  List iconimage = [
    "Image/Alphabeticon.png",
    "Image/bodypartsicon.jpeg",
    "Image/coloricon.jpeg",
    "Image/fruitsicon.png",
    "Image/NumberIcon.png",
    "Image/shape1.png",
    "Image/vegetableicon.png"
  ];

  stopMusic() async {
    bool ismusicplaying = box.read("sound_key") ?? true;
    logger.i("ismusicplaying==>$ismusicplaying");
    if (ismusicplaying) {
      ismusicplaying = false;
      await box.write("sound_key", ismusicplaying);
      player.setAsset("Audio/s1.mp3");
      player.pause();
    } else {
      ismusicplaying = true;
      await box.write("sound_key", ismusicplaying);
      player.setAsset("Audio/s1.mp3");
      player.setLoopMode(LoopMode.one);
      player.play();
    }
  }

  stopSound() async {
    bool isplaying = box.read("popaudio") ?? true;
    logger.i("isplaying==>$isplaying");
    if (isplaying) {
      isplaying = false;
      await box.write("popaudio", isplaying);
      //player1.setAsset("Audio/Notification.mp3");
      player1.stop();
    } else {
      isplaying = true;
      await box.write("popaudio", isplaying);
      player1.setAsset("Audio/Notification.mp3");
      //player1.play();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    playmusic();
  }

  void playmusic() {
    bool ismusicplay = box.read("sound_key") ?? true;

    if (ismusicplay) {
      player.setAsset("Audio/s1.mp3");
      player.setLoopMode(LoopMode.one);
      player.play();
    } else {
      player.setAsset("Audio/s1.mp3");
      player.pause();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("Image/hbg1.jpg"), fit: BoxFit.fill)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    "Image/w1.png",
                    fit: BoxFit.fill,
                    height: 40.sp,
                  ),
                  SizedBox(
                    width: 50.sp,
                  ),
                  Padding(
                    padding:  EdgeInsets.only(right: 10.sp),
                    child: GestureDetector(
                      onTap: () {
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.transparent.withOpacity(0.8),
                          transitionDuration: const Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return Container(
                                margin: EdgeInsets.only(
                                    top: 20.sp, left: 30.sp, right: 30.sp),
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20.sp),
                                      topRight: Radius.circular(20.sp)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    GestureDetector(
                                        onTap: () {},
                                        child: AutoSizeText(
                                          "Privacy policy",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        )),
                                    GestureDetector(
                                        onTap: () {},
                                        child: AutoSizeText(
                                          "Rate Us ",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        )),
                                    GestureDetector(
                                        onTap: () {},
                                        child: AutoSizeText(
                                          "Contacts",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        )),
                                    GestureDetector(
                                        onTap: () {
                                          Share.share('');
                                        },
                                        child: AutoSizeText(
                                          "Share",
                                          style: GoogleFonts.tillana(
                                            letterSpacing: 1.sp,
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                            color: const Color(0xff331D2C),
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        )),
                                  ],
                                ));
                          },
                          transitionBuilder: (context, anim1, anim2, child) {
                            return SlideTransition(
                              position: Tween(
                                      begin: Offset(0, _fromTop ? 1 : -1),
                                      end: const Offset(0, 0))
                                  .animate(anim1),
                              child: child,
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 30.sp,
                        width: 25.sp,
                        decoration: BoxDecoration(
                            color: const Color(0xffEA1179),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(color: Colors.black, blurRadius: 10.sp)
                            ]),
                        child: Icon(
                          Icons.settings,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CarouselSlider.builder(
                  itemCount: 7,
                  options: CarouselOptions(
                    height: 100.sp,
                    viewportFraction: 0.3,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.35,
                    enableInfiniteScroll: false,
                    initialPage: 2,
                    autoPlay: false,
                  ),
                  itemBuilder:
                      (BuildContext context, int index, int realIndex) {
                    return GestureDetector(
                      onTap: () {
                        switch (realIndex) {
                          case 0:
                            Navigator.pushNamed(
                                context, Alphabetpage.routename);
                            break;
                          case 1:
                            Navigator.pushNamed(
                                context, BodypartsPage.routename);
                            break;
                          case 2:
                            Navigator.pushNamed(context, ColorsPage.routename);
                            break;
                          case 3:
                            Navigator.pushNamed(context, FruitsPage.routename);
                            break;
                          case 4:
                            Navigator.pushNamed(context, NumbersPage.routename);
                            break;
                          case 5:
                            Navigator.pushNamed(context, ShapePage.routename);
                            break;
                          case 6:
                            Navigator.pushNamed(
                                context, Vegetablepage.routename);
                            break;
                          default:
                            print("404 Not found");
                            break;
                        }
                      },
                      child: Center(
                        child: Container(
                            margin: EdgeInsets.all(10.sp),
                            height: 82.sp,
                            width: 82.sp,
                            decoration: BoxDecoration(
                                color: Colors.black38,
                                border: Border.all(
                                    color: Colors.black, width: 2.sp),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.sp)),
                                image: DecorationImage(
                                    image: AssetImage(
                                      "${iconimage[index]}",
                                    ),
                                    fit: BoxFit.fill))),
                      ),
                    );
                  },
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 10.sp),
                    child: Image.asset(
                      "Image/sharebtn.png",
                      fit: BoxFit.fill,
                      height: 28.sp,
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          stopSound();
                          setState(() {});
                        },
                        child: Container(
                          height: 30.sp,
                          width: 25.sp,
                          decoration: BoxDecoration(
                              // color:Colors.white,
                              gradient: const LinearGradient(colors: [
                                Color(0xffEA1179),
                                Color(0xffEA1179),
                                // Color(0xfff7797d),
                              ]),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black, blurRadius: 10.sp)
                              ]),
                          child: Icon(
                            box.read("popaudio") ?? true
                                ? Icons.volume_up_rounded
                                : Icons.volume_off_rounded,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.sp,
                      ),
                      GestureDetector(
                        onTap: () {
                          stopMusic();
                          setState(() {});
                        },
                        child: Container(
                          height: 30.sp,
                          width: 25.sp,
                          decoration: BoxDecoration(
                              // color:Colors.white,
                              gradient: const LinearGradient(colors: [
                                Color(0xffEA1179),
                                Color(0xffEA1179),
                                // Color(0xfff7797d),
                              ]),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black, blurRadius: 10.sp)
                              ]),
                          child: Icon(
                            box.read("sound_key") ?? true
                                ? Icons.music_note_rounded
                                : Icons.music_off_rounded,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.sp,
                      )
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
