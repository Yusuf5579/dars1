class Malumot {
  final String name;
  final String image;
  final String type;
  final int price;
  final int id;

  const Malumot({
    required this.name,
    required this.image,
    required this.type,
    required this.price,
    required this.id,
  });

  factory Malumot.fromJson(Map<String, dynamic> json) {
    return Malumot(
      name: json['name'],
      image: json['image'],
      type: json['type'],
      price: json['price'],
      id: int.tryParse(json['id'].toString()) ?? 0,
    );
  }
}
