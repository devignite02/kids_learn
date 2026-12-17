import 'package:flutter/widgets.dart';
import 'package:kids_learn/jsons/json_cache_helper.dart';

class Alphabetsjson {
  final BuildContext context;
  Alphabetsjson(this.context);

  Future<Alphabets> aplhabet() async {
    final shapejson = await fetchCachedJson(
      'cache_alphabets_json',
      'https://devignit.com/kidspreschool/json/alphabets.json',
    );
    final alphabets = Alphabets.fromJson(shapejson);
    if (context.mounted && alphabets.data != null) {
      precacheCategoryImages(context, [
        alphabets.data!.backgroundimage,
        ...?alphabets.data!.alphabet?.expand((e) => [e.aplphabetimage, e.image]),
      ]);
    }
    return alphabets;
  }
}

class Alphabets {
  Data? data;

  Alphabets({this.data});

  Alphabets.fromJson(Map<String, dynamic> json) {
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
  List<Alphabet>? alphabet;

  Data({this.backgroundimage, this.alphabet});

  Data.fromJson(Map<String, dynamic> json) {
    backgroundimage = json['backgroundimage'];
    if (json['alphabet'] != null) {
      alphabet = <Alphabet>[];
      json['alphabet'].forEach((v) {
        alphabet!.add(new Alphabet.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundimage'] = this.backgroundimage;
    if (this.alphabet != null) {
      data['alphabet'] = this.alphabet!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Alphabet {
  String? title;
  String? aplphabetimage;
  String? image;

  Alphabet({this.title, this.aplphabetimage, this.image});

  Alphabet.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    aplphabetimage = json['aplphabetimage'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['aplphabetimage'] = this.aplphabetimage;
    data['image'] = this.image;
    return data;
  }
}


