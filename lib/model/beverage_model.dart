class BeverageModel {
  int id;
  String title;
  double price;
  String image;
  String description;
  BeverageModel(this.id, this.title, this.price, this.image, this.description);

  
}

List<BeverageModel> beverage = [
   BeverageModel(
    111,
    "Iced Americano",
    4.0,
    "https://tse1.mm.bing.net/th/id/OIP.FZ1gPlLgvSNdAB4tI2eZsQHaH8?rs=1&pid=ImgDetMain&o=7&rm=3",
    "For the coffee purist: two shots of our ethically sourced, dark-roasted Arabica espresso are carefully poured over chilled filtered water and a generous scoop of artisanal ice cubes."),

  BeverageModel(
    112,
    "Matcha Latte",
    5.5,
    "https://images.unsplash.com/photo-1515823064-d6e0c04616a7?q=80&w=500",
    "A vibrant and earthy beverage crafted from ceremonial-grade Japanese matcha whisked into a smooth paste and combined with perfectly steamed, velvety micro-foam milk."),

  BeverageModel(
    113,
    "Fresh Orange Juice",
    4.5,
    "https://tse3.mm.bing.net/th/id/OIP.adftlHfKuxwTXf8SjPIvJQHaFj?rs=1&pid=ImgDetMain&o=7&rm=3",
    "Start your morning right with 100% pure ."),

  BeverageModel(
    114,
    "Strawberry Smoothie",
    6.0,
    "https://tse4.mm.bing.net/th/id/OIP.PNKHms9_8CfkRhee18UYwwHaLH?rs=1&pid=ImgDetMain&o=7&rm=3",
    "A thick and creamy blend of sun-ripened organic strawberries, chilled Greek yogurt for a protein boost, and a touch of raw wildflower honey for sweetness. "),

  BeverageModel(
    115,
    "Caramel Macchiato",
    5.75,
    "https://images.unsplash.com/photo-1485808191679-5f86510681a2?q=80&w=500",
    "A beautiful layered creation starting with sweet vanilla-infused syrup, followed by silky steamed milk and a cloud of foam, through which we pour two shots of rich espresso."),

  BeverageModel(
    116,
    "Classic Lemonade",
    3.5,
    "https://tse1.mm.bing.net/th/id/OIP.ydiGmUq8-rmG5uwrnNf3-AHaLH?rs=1&pid=ImgDetMain&o=7&rm=3",
    "The ultimate summer refresher, made from scratch using freshly squeezed lemons, pure cane sugar, and filtered spring water."),

  BeverageModel(
    117,
    "Iced Tea",
    4.5,
    "https://tse1.mm.bing.net/th/id/OIP.xB48LdOrAEKA_bBrd-7eBgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
    "An aromatic and cooling blend of premium black tea leaves, brewed to strength and sweetened with a touch of condensed milk for a creamy texture inspired by Southeast Asian recipes."),

  BeverageModel(
    118,
    "Hot Chocolate",
    5.0,
    "https://th.bing.com/th/id/OIP.OWVh4hNHfwz3krXT4cs-eAHaLH?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3",
    "A decadent and warming treat made by melting premium 70% dark chocolate shavings into whole milk."),

  BeverageModel(
    119,
    "Coca cola",
    1.0,
    "https://cdn.shopify.com/s/files/1/0372/4450/2149/products/4946406_coke-cola-origina-lata-12-oz-355-ml-011_994x994.jpg?v=1588181236",
    "With 350ml, original taste."),

  BeverageModel(
    120,
    "Peach Iced Tea",
    4.0,
    "https://images.unsplash.com/photo-1556679343-c7306c1976bc?q=80&w=500",
    "We take high-quality black tea leaves and cold-brew them for 12 hours to minimize bitterness, then infuse the tea with a luscious, natural peach nectar."),
];