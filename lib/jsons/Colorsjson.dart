import 'dart:convert';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;


class Colorsjson{
  Colorsjson(BuildContext context);


  Future <Colorsdata> colorData() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/colors.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var colorjson = jsonDecode(response.body);
    Colorsdata colorlist = Colorsdata.fromJson(colorjson);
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
