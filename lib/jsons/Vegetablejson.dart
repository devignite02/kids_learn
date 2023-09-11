
import 'dart:convert';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;


class Vegetablejson{
  Vegetablejson(BuildContext context);



  Future <Vegetable> vegetableData() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/vagetable.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var vegejson = jsonDecode(response.body);
    Vegetable vegetablelist = Vegetable.fromJson(vegejson);
    return vegetablelist;
  }


}
class Vegetable {
  Data? data;

  Vegetable({this.data});

  Vegetable.fromJson(Map<String, dynamic> json) {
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
  List<VAGETABLES>? vAGETABLES;

  Data({this.backgroundimage, this.vAGETABLES});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['VAGETABLES'] != null) {
      vAGETABLES = <VAGETABLES>[];
      json['VAGETABLES'].forEach((v) {
        vAGETABLES!.add(VAGETABLES.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['backgroundimage'] = backgroundimage;
    if (vAGETABLES != null) {
      data['VAGETABLES'] = vAGETABLES!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VAGETABLES {
  String? title;
  String? vegetableimage;

  VAGETABLES({this.title, this.vegetableimage});

  VAGETABLES.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    vegetableimage = json['vegetableimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['vegetableimage'] = vegetableimage;
    return data;
  }
}

