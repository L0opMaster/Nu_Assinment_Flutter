class Promotion {
  int id;
  String title;
  double price;
  String image;
  String description;

  Promotion(this.id, this.title, this.price, this.image, this.description);
}

List<Promotion> promotion = [
  
   Promotion(
    101,  
    "Pepperoni Pizza",
    15.00,  
    "https://images.unsplash.com/photo-1628840042765-356cda07504e?q=80&w=500",
    "Hand-tossed dough with spicy pepperoni and mozzarella."),

  Promotion( 
    102,
   "Classic Cheeseburger",
    12.50, 
    "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=500",
    "Wagyu beef, cheddar, lettuce, and secret sauce." 
   ),
    
  Promotion(
    103, 
    "Chicken Alfredo",  
    14.00,  
    "https://images.unsplash.com/photo-1645112481338-3560e0268571?q=80&w=500",
    "Fettuccine pasta in a rich, creamy garlic parmesan sauce."),

  Promotion(
    104, 
    "Steak Frites", 
    22.00, 
    "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?q=80&w=500",
    "Grilled ribeye served with crispy golden fries."),

  Promotion(
    105, 
    "Penne Arrabbiata", 
    13.00,  
    "https://images.unsplash.com/photo-1546549032-9571cd6b27df?q=80&w=500",
    "Spicy tomato sauce with garlic, chili, and fresh parsley over penne."
  ),

  Promotion(
    106,
    "Butter Chicken",
    16.00, 
    "https://images.unsplash.com/photo-1588166524941-3bf61a9c41db?q=80&w=500",
    "Tender chicken in a mild, spiced tomato-cream curry."), 
  Promotion( 
    107, 
    "Club Sandwich", 
    11.00, 
    "https://images.unsplash.com/photo-1525351326368-efbb5cb6814d?q=80&w=500",
    "Triple-decker with turkey, bacon, tomato, and mayo."), 
  Promotion( 
    108,
    "Beef Tacos", 
    10.50,  
    "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?q=80&w=500",
    "Three soft shells with seasoned beef, salsa, and lime."),
  Promotion( 
    109,
     "Vegetable Lasagna", 
      13.00,
     "https://images.unsplash.com/photo-1619895092538-128341789043?q=80&w=500",
     "Layered pasta with ricotta, spinach, and marinara."), 
  Promotion(
    110,
    "Grilled Caesar Salad",
    12.00,  
    "https://images.unsplash.com/photo-1550304943-4f24f54ddde9?q=80&w=500",
    "Romaine lettuce, croutons, and creamy dressing."),
  
  Promotion(
    111,
   "Iced Americano",
    4.0,
    "https://images.unsplash.com/photo-1553909489-cd47e0907980?q=80&w=500",
   "Strong espresso shots over cold water and ice."),
  Promotion(
     112,
     "Matcha Latte",
     5.5,
     "https://images.unsplash.com/photo-1515823064-d6e0c04616a7?q=80&w=500",
     "Ceremonial grade green tea with steamed milk."),
  Promotion(
    113,
   "Fresh Orange Juice",
     4.5,
     "https://images.unsplash.com/photo-1613478223719-2ab802602423?q=80&w=500",
     "100% squeezed oranges with pulp."),
  Promotion(
    114,
     "Strawberry Smoothie",
      6.0,
      "https://images.unsplash.com/photo-1502741224143-90386d7f8c82?q=80&w=500",
      "Blended strawberries, yogurt, and honey."),
  Promotion(
       115,
       "Caramel Macchiato",
     5.75,
     "https://images.unsplash.com/photo-1485808191679-5f86510681a2?q=80&w=500",
       "Espresso with vanilla syrup and caramel drizzle."),
  Promotion(
      116,
      "Classic Lemonade",
        3.5,
       "https://images.unsplash.com/photo-1523362628745-0c100150b504?q=80&w=500",
       "Refreshing blend of lemon, sugar, and fresh mint."),
  Promotion(
      117,
      "Iced Tea",
       4.5,
       "https://images.unsplash.com/photo-1572635196237-14b3f281503f?q=80&w=500",
       "Sweetened black tea with evaporated milk and spices."),
  Promotion(
    118,
    "Hot Chocolate",
    5.0,
    "https://images.unsplash.com/photo-1544787210-2211d7c86bcc?q=80&w=500",
    "Rich cocoa topped with fluffy mini marshmallows."),
  Promotion(
       119,
       "Sparkling Water",
       3.0,
       "https://images.unsplash.com/photo-1559839914-17aae19cea9e?q=80&w=500",
      "Carbonated mineral water with a twist of lime."),
  Promotion(
     120,
    "Peach Iced Tea",
     4.0,
   "https://images.unsplash.com/photo-1556679343-c7306c1976bc?q=80&w=500",
    "Cold-brewed black tea infused with peach nectar."),

  Promotion(
    121,
     "NY Cheesecake",
     7.50,
     "https://images.unsplash.com/photo-1533134242443-d4fd215305ad?q=80&w=500",
    "Graham cracker crust with a creamy, rich filling."),
  Promotion(
    122,
    "Chocolate Lava Cake",
    8.50,
    "https://images.unsplash.com/photo-1624353365286-3f8d62daad51?q=80&w=500",
    "Warm cake with a gooey, molten chocolate center."),
  Promotion(
    123,
    "Tiramisu",
     8.00,
    "https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?q=80&w=500",
    "Coffee-soaked ladyfingers with mascarpone cream."),
  Promotion(
    124,
    "Apple Pie",
     6.50,
    "https://images.unsplash.com/photo-1568571780765-9276ac6b2ad2?q=80&w=500",
     "Flaky crust filled with cinnamon-spiced apples."),
  Promotion(
     125,
    "Red Velvet Cupcake",
     4.50,
     "https://images.unsplash.com/photo-1614707267537-b85aaf00c4b7?q=80&w=500",
    "Topped with smooth cream cheese frosting."),
  Promotion(
    126,
    "Choco-Chip Cookies",
     3.50,
    "https://images.unsplash.com/photo-1499636136210-65422ff04a52?q=80&w=500",
    "Soft and chewy with semi-sweet chocolate chunks."),
  Promotion(
    127,
     "Mango Sticky Rice",
    7.00,
     "https://images.unsplash.com/photo-1621235123906-896937613588?q=80&w=500",
     "Sweet glutinous rice with fresh mango slices."),
  Promotion(
   128,
   "Creme Brulee",
    9.00,
     "https://images.unsplash.com/photo-1470124182917-cc6e71b22ecc?q=80&w=500",
     "Vanilla custard with a brittle burnt sugar topping."),
  Promotion(
    129,
    "Fudge Brownie",
    5.50,
    "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?q=80&w=500",
    "Dense chocolate square served with vanilla ice cream."),
  Promotion(
    130,
    "Banana Split",
    9.50,
    "https://images.unsplash.com/photo-1611080626919-7cf5a9dbab5b?q=80&w=500",
     "Three scoops of ice cream with toppings and banana."),
  
];
