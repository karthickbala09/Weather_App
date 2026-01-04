// To parse this JSON data, do
//
//     final searchModelClass = searchModelClassFromJson(jsonString);

import 'dart:convert';

List<SearchModelClass> searchModelClassFromJson(String str) => List<SearchModelClass>.from(json.decode(str).map((x) => SearchModelClass.fromJson(x)));

String searchModelClassToJson(List<SearchModelClass> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchModelClass {
    String name;
    LocalNames localNames;
    double lat;
    double lon;
    String country;
    String state;

    SearchModelClass({
        required this.name,
        required this.localNames,
        required this.lat,
        required this.lon,
        required this.country,
        required this.state,
    });

    factory SearchModelClass.fromJson(Map<String, dynamic> json) => SearchModelClass(
        name: json["name"],
        localNames: LocalNames.fromJson(json["local_names"]),
        lat: json["lat"]?.toDouble(),
        lon: json["lon"]?.toDouble(),
        country: json["country"],
        state: json["state"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "local_names": localNames.toJson(),
        "lat": lat,
        "lon": lon,
        "country": country,
        "state": state,
    };
}

class LocalNames {
    String te;
    String he;
    String ru;
    String ar;
    String ta;
    String sr;
    String hi;
    String zh;
    String fa;
    String ja;
    String en;
    String pa;
    String mr;
    String kn;
    String ur;
    String ml;

    LocalNames({
        required this.te,
        required this.he,
        required this.ru,
        required this.ar,
        required this.ta,
        required this.sr,
        required this.hi,
        required this.zh,
        required this.fa,
        required this.ja,
        required this.en,
        required this.pa,
        required this.mr,
        required this.kn,
        required this.ur,
        required this.ml,
    });

    factory LocalNames.fromJson(Map<String, dynamic> json) => LocalNames(
        te: json["te"],
        he: json["he"],
        ru: json["ru"],
        ar: json["ar"],
        ta: json["ta"],
        sr: json["sr"],
        hi: json["hi"],
        zh: json["zh"],
        fa: json["fa"],
        ja: json["ja"],
        en: json["en"],
        pa: json["pa"],
        mr: json["mr"],
        kn: json["kn"],
        ur: json["ur"],
        ml: json["ml"],
    );

    Map<String, dynamic> toJson() => {
        "te": te,
        "he": he,
        "ru": ru,
        "ar": ar,
        "ta": ta,
        "sr": sr,
        "hi": hi,
        "zh": zh,
        "fa": fa,
        "ja": ja,
        "en": en,
        "pa": pa,
        "mr": mr,
        "kn": kn,
        "ur": ur,
        "ml": ml,
    };
}
