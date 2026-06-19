class Users {
  final String name;
  final String lastname;
  final String city;
  final String image;
  final String id;

  const Users({
    required this.name,
    required this.lastname,
    required this.city,
    required this.image,
    required this.id,
  });

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      name: json['name'],
      lastname: json['lastname'],
      city: json['city'],
      image: json['image'],
      id: json['id'],
    );
  }

  
  Map <String,dynamic> toJson () {
   return {
      'name' : name,
  'image' : image,
  'city' : city,
 'lastname' : lastname,
  'id' : id,
   };
  }
}
