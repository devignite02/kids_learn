import 'package:flutter/material.dart';
import 'package:kids_learn/Screens/Alphabets/Alphabetpage.dart';
import 'package:kids_learn/Screens/Colors/ColorsPage.dart';
import 'package:kids_learn/Screens/Fruits/FruitsPage.dart';
import 'package:kids_learn/Screens/Numbers/Numberspage.dart';
import 'package:kids_learn/Screens/Vegetable/Vegetablepage.dart';
import 'package:kids_learn/Screens/bodyparts/BodypartsPage.dart';

import '../GamesCategorys/Homepage.dart';
import '../Screens/Shape/ShapePage.dart';

class Route {
  static MaterialPageRoute onRouteGenrator(settings) {
    switch (settings.name) {
      case GamesCategoryPage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const GamesCategoryPage(),
        );
      case ShapePage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const ShapePage(),
        );
      case Alphabetpage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Alphabetpage(),
        );
      case NumbersPage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const NumbersPage(),
        );
      case BodypartsPage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const BodypartsPage(),
        );
      case ColorsPage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const ColorsPage(),
        );
        case FruitsPage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const FruitsPage(),
        );
        case Vegetablepage.routename:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Vegetablepage(),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Material(
            child: Center(child: Text("404 Page not found")),
          ),
        );
    }
  }
}
