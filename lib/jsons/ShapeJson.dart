import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ShapeJson{

  ShapeJson(BuildContext context);

  Future<Shape>shapeData() async {
    var url =
    Uri.parse('http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/shape.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var shapejson = jsonDecode(response.body);
    Shape shapedatalist = Shape.fromJson(shapejson);
    return shapedatalist;
  }
}
class Shape {
  Data? data;

  Shape({this.data});

  Shape.fromJson(Map<String, dynamic> json) {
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
  List<Shapes>? shapes;

  Data({this.backgroundimage, this.shapes});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['shapes'] != null) {
      shapes = <Shapes>[];
      json['shapes'].forEach((v) {
        shapes!.add(new Shapes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundimage'] = this.backgroundimage;
    if (this.shapes != null) {
      data['shapes'] = this.shapes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Shapes {
  String? image;
  String? shapename;

  Shapes({this.image, this.shapename});

  Shapes.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    shapename = json['shapename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image'] = this.image;
    data['shapename'] = this.shapename;
    return data;
  }
}

