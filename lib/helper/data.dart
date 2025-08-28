import 'package:newsapp/models/category_model.dart';

List<CategoryModel> getCategories() {
  return [
    CategoryModel(
      categoryName: "Business",
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1661758211006-d41106e4be4d?q=80&w=1171&auto=format&fit=crop",
    ),
    CategoryModel(
      categoryName: "Entertainment",
      imageUrl:
          "https://images.unsplash.com/photo-1603190287605-e6ade32fa852?w=500&auto=format&fit=crop&q=60",
    ),
    CategoryModel(
      categoryName: "General",
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1676585567118-3b252570f001?w=500&auto=format&fit=crop&q=60",
    ),
    CategoryModel(
      categoryName: "Health",
      imageUrl:
          "https://images.unsplash.com/photo-1505751172876-fa1923c5c528?w=500&auto=format&fit=crop&q=60",
    ),
    CategoryModel(
      categoryName: "Science",
      imageUrl:
          "https://images.unsplash.com/photo-1518152006812-edab29b069ac?w=500&auto=format&fit=crop&q=60",
    ),
    CategoryModel(
      categoryName: "Sports",
      imageUrl:
          "https://images.unsplash.com/photo-1530549387789-4c1017266635?w=500&auto=format&fit=crop&q=60",
    ),
    CategoryModel(
      categoryName: "Technology",
      imageUrl:
          "https://images.unsplash.com/photo-1568952433726-3896e3881c65?w=500&auto=format&fit=crop&q=60",
    ),
  ];
}
