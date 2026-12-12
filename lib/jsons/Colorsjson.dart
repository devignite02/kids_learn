import 'package:flutter/widgets.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class Colorsjson {
  final BuildContext context;
  Colorsjson(this.context);

  Future<Colorsdata> colorData() async {
    final colorjson = await fetchCachedJson(
      'cache_colors_json',
      'https://devignit.com/kidspreschool/json/colors.json',
    );
    final colorlist = Colorsdata.fromJson(colorjson);
    if (context.mounted && colorlist.data != null) {
      precacheCategoryImages(context, [
        colorlist.data!.backgroundimage,
        ...?colorlist.data!.colors?.map((e) => e.colorimage),
      ]);
    }
    return colorlist;
  }
}

class Colorsdata {
  Data? data;

  Colorsdata({this.data});

  Colorsdata.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? backgroundimage;
  List<Colors>? colors;

  Data({this.backgroundimage, this.colors});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['Colors'] != null) {
      colors = <Colors>[];
      json['Colors'].forEach((v) {
        colors!.add(new Colors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundimage'] = this.backgroundimage;
    if (this.colors != null) {
      data['Colors'] = this.colors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Colors {
  String? title;
  String? colorimage;

  Colors({this.title, this.colorimage});

  Colors.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    colorimage = json['colorimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['colorimage'] = this.colorimage;
    return data;
  }
}
