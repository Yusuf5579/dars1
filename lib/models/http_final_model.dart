class Item{
  final String title;
  final String description;
  final String image;
  final int id;

  const Item({
    required this.title,
    required this.description,
    required this.image,
    required this.id,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      title: json['title'],
      description: json['description'],
      image: json['image'],
      id: json['id'],
    );
  }
}
