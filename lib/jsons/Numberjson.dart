import 'dart:convert';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;

class Numberjson{
  static var aplhabetdata;

  Numberjson(BuildContext context);


  Future<Numbers> number() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/numbers.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var shapejson = jsonDecode(response.body);
    Numbers numbers = Numbers.fromJson(shapejson);
    return numbers;
  }

}
class Numbers {
  Data? data;

  Numbers({this.data});

  Numbers.fromJson(Map<String, dynamic> json) {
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
  List<Number>? number;

  Data({this.backgroundimage, this.number});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['Number'] != null) {
      number = <Number>[];
      json['Number'].forEach((v) {
        number!.add(new Number.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundimage'] = this.backgroundimage;
    if (this.number != null) {
      data['Number'] = this.number!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Number {
  String? title;
  String? numberimage;

  Number({this.title, this.numberimage});

  Number.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    numberimage = json['numberimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['numberimage'] = this.numberimage;
    return data;
  }
}
