import 'package:flutter/widgets.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class Fruitsjson {
  final BuildContext context;
  Fruitsjson(this.context);

  Future<Fruit> fruitData() async {
    final fruitjson = await fetchCachedJson(
      'cache_fruits_json',
      'https://devignit.com/kidspreschool/json/fruits.json',
    );
    final friutlist = Fruit.fromJson(fruitjson);
    if (context.mounted && friutlist.data != null) {
      precacheCategoryImages(context, [
        friutlist.data!.backgroundimage,
        ...?friutlist.data!.fruits?.map((e) => e.fruitimage),
      ]);
    }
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

