
import 'package:flutter/widgets.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class Vegetablejson {
  final BuildContext context;
  Vegetablejson(this.context);

  Future<Vegetable> vegetableData() async {
    final vegejson = await fetchCachedJson(
      'cache_vegetable_json',
      'https://devignit.com/kidspreschool/json/vagetable.json',
    );
    final vegetablelist = Vegetable.fromJson(vegejson);
    if (context.mounted && vegetablelist.data != null) {
      precacheCategoryImages(context, [
        vegetablelist.data!.backgroundimage,
        ...?vegetablelist.data!.vAGETABLES?.map((e) => e.vegetableimage),
      ]);
    }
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

