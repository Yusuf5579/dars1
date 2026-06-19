class Countries {
  final String abbreviation;
  final String capital;
  final String currency;
  final String name;
  final String phone;
  final int population;
  final Media media;
  final int id;

  const Countries({
    required this.abbreviation,
    required this.capital,
    required this.currency,
    required this.name,
    required this.population,
    required this.media,
    required this.id, required this.phone,
  });

  factory Countries.fromJson(Map<String, dynamic> json) {
    return Countries(
      abbreviation: json['abbreviation'],
      capital: json['capital'],
      currency: json['currency'],
      name: json['name'],
      phone: json['phone'],
      population:int.tryParse(json['population'].toString(),) ?? 0,
      media: Media.fromJson(json['media']),
      id: int.tryParse(json['id'].toString(),) ?? 0
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'abbreviation': abbreviation,
      'capital': capital,
      'currency': currency,
      'name': name,
      'phone' : phone,
      'population': population,
      'media': media.toJson(),
      
    };
  }
}

class Media {
  final String flag;
  final String emblem;
  final String orthographic;

  const Media({
    required this.flag,
    required this.emblem,
    required this.orthographic,
  });

  factory Media.fromJson(Map<String, dynamic> json) {
    return Media(
      flag: json['flag']?.toString() ?? '',
      emblem: json['emblem']?.toString() ?? '',
      orthographic: json['orthographic']?.toString() ?? '',
    );
  }
  Map <String,dynamic> toJson ( ) {
   return {'flag' : flag,
   'emblem' : emblem,
   'orthographic' : orthographic
   };
  }
}
