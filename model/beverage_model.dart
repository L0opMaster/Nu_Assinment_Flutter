class BeverageModel {
  int id;
  String title;
  double price;
  String image;
  String description;
  BeverageModel(this.id, this.title, this.price, this.image, this.description);

  static fromJson(e) {}
}

List<BeverageModel> beverage = [
  BeverageModel(
    101,
    "ឆាក្តៅ",
    3.5,
    "https://s9.kh1.co/4a/4a00f7f022977efa4aee26726ac41ace0bca0fc2.jpg",
    "ក្តៅហិរហោះccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  ),
];
