class Productmodel {
  final String id;
  final String name;
  final double price;
  final String image; 
  bool isFavorite;

  
late  int quntity;
  Productmodel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.isFavorite = false, 
    this.quntity = 1,
  });
}
