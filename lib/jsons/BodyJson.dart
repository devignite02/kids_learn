import 'dart:convert';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;

class BodyJson {

  BodyJson(BuildContext context);

  Future <BodyParts> bodyData() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/bodyparts.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var bodyjson = jsonDecode(response.body);
    BodyParts bodypatslist = BodyParts.fromJson(bodyjson);
    return bodypatslist;
  }
}

class BodyParts {
  Data? data;

  BodyParts({this.data});

  BodyParts.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? backgroundimage;
  List<Bodyparts>? bodyparts;

  Data({this.backgroundimage, this.bodyparts});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['Bodyparts'] != null) {
      bodyparts = <Bodyparts>[];
      json['Bodyparts'].forEach((v) {
        bodyparts!.add(Bodyparts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['backgroundimage'] = backgroundimage;
    if (bodyparts != null) {
      data['Bodyparts'] = bodyparts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Bodyparts {
  String? title;
  String? bodyimage;

  Bodyparts({this.title, this.bodyimage});

  Bodyparts.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    bodyimage = json['bodyimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['bodyimage'] = bodyimage;
    return data;
  }
}
