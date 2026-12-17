import 'package:flutter/material.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class ShapeJson {
  final BuildContext context;
  ShapeJson(this.context);

  Future<Shape> shapeData() async {
    final shapejson = await fetchCachedJson(
      'cache_shape_json',
      'https://devignit.com/kidspreschool/json/shape.json',
    );
    final shapedatalist = Shape.fromJson(shapejson);
    if (context.mounted && shapedatalist.data != null) {
      precacheCategoryImages(context, [
        shapedatalist.data!.backgroundimage,
        ...?shapedatalist.data!.shapes?.map((e) => e.image),
      ]);
    }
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

