import 'dart:convert';

import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;


class Fruitsjson{
  Fruitsjson(BuildContext context);

  Future <Fruit> fruitData() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/fruits.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var fruitjson = jsonDecode(response.body);
    Fruit friutlist = Fruit.fromJson(fruitjson);
    return friutlist;
  }


}
class Fruit {
  Data? data;

  Fruit({this.data});

  Fruit.fromJson(Map<String, dynamic> json) {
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
  List<Fruits>? fruits;

  Data({this.backgroundimage, this.fruits});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['Fruits'] != null) {
      fruits = <Fruits>[];
      json['Fruits'].forEach((v) {
        fruits!.add(new Fruits.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundimage'] = this.backgroundimage;
    if (this.fruits != null) {
      data['Fruits'] = this.fruits!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Fruits {
  String? title;
  String? fruitimage;

  Fruits({this.title, this.fruitimage});

  Fruits.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    fruitimage = json['fruitimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['fruitimage'] = this.fruitimage;
    return data;
  }
}

