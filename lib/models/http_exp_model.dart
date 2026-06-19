class Tool {
  final String name;
  final String lastname;
  final String city;
  final String image;
  final int id;

  const Tool({
    required this.name,
    required this.lastname,
    required this.city,
    required this.image,
    required this.id,
  });

  factory Tool.fromJson(Map<String, dynamic> json) {
    return Tool(
      name: json['name'],
      lastname: json['lastname'],
      city: json['city'],
      image: json['image'],
      id: int.tryParse(json['id'].toString()) ?? 0,
    );
  }
}
