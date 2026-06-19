 class Devices {
  final String name;
  final String image;
  final String type;
  final int price;
  final String id;

  const Devices({
    required this.name,
    required this.image,
    required this.type,
    required this.price,
    required this.id,
  });

  factory Devices.fromJson(Map<String, dynamic> json) {
    return Devices(
      name: json['name'],
      image: json['image'],
      type: json['type'],
      price: json['price'],
      id: json['id'],
    );
  }

}
