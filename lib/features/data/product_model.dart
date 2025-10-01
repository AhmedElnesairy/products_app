class ProductModel {
  final int id;
  final String title;
  final String image;
  final num price;
  final String description;
  final String category;
  final RatingModel rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.description,
    required this.category,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    title: json["title"],
    image: json["image"],
    price: json["price"],
    description: json["description"],
    category: json["category"],
    rating: RatingModel.fromJson(json["rating"]),
  );
}

class RatingModel {
  final num rate;
  final num count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      RatingModel(rate: json["rate"], count: json["count"]);
}
