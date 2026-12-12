import 'package:flutter/widgets.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class BodyJson {
  final BuildContext context;
  BodyJson(this.context);

  Future<BodyParts> bodyData() async {
    final bodyjson = await fetchCachedJson(
      'cache_bodyparts_json',
      'https://devignit.com/kidspreschool/json/bodyparts.json',
    );
    final bodypatslist = BodyParts.fromJson(bodyjson);
    if (context.mounted && bodypatslist.data != null) {
      precacheCategoryImages(context, [
        bodypatslist.data!.backgroundimage,
        ...?bodypatslist.data!.bodyparts?.map((e) => e.bodyimage),
      ]);
    }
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
