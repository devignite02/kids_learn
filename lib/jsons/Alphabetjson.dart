import 'dart:convert';

import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;

class Alphabetsjson {

  Alphabetsjson(BuildContext context);

  Future<Alphabets> aplhabet() async {
    var url = Uri.parse(
        'http://miracocopepsi.com/admin/mayur/coc/office/janvi/kidspreschool/json/alphabets.json');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var shapejson = jsonDecode(response.body);
    Alphabets alphabets = Alphabets.fromJson(shapejson);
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


