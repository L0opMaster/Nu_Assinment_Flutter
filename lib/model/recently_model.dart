class RecentlyModel {
  int id;
  String title;
  double price;
  String image;
  String description;

  RecentlyModel(this.id, this.title, this.price, this.image, this.description);
}

List<RecentlyModel> recently = [
  
  RecentlyModel(
    101,  
    "Pepperoni Pizza",
    15.00,  
    "https://images.unsplash.com/photo-1628840042765-356cda07504e?q=80&w=500",
    "A timeless classic featuring our signature hand-tossed sourdough crust, topped with a zesty San Marzano tomato sauce, a generous layer of melted premium whole-milk mozzarella, and crispy, curled pepperoni slices that provide a perfect spicy kick in every bite."),

  RecentlyModel( 
    102,
    "Classic Cheeseburger",
    12.50, 
    "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=500",
    "Indulge in a juicy, flame-grilled Wagyu beef patty cooked to medium perfection, layered with double-thick melted sharp cheddar cheese, crisp iceberg lettuce, vine-ripened tomatoes all sandwiched between a toasted, buttery brioche bun." 
    ),
    
  RecentlyModel(
    103, 
    "Chicken Alfredo",  
    14.00,  
    "https://bing.com/th?id=OSK.3ef5091855cfa078392705d605fd2c4d",
    "Experience true comfort with a mound of al dente fettuccine pasta tossed in a velvety, small-batch Alfredo sauce made from heavy cream, and roasted garlic, topped with sliced herb-marinated grilled chicken breast and a sprinkle of fresh parsley."),

  RecentlyModel(
    104, 
    "Steak Frites", 
    22.00, 
    "https://bing.com/th?id=OSK.e61cf3217a51b7a44c93eda05d7b9d48",
    "A premium 10-ounce center-cut ribeye steak, seasoned with sea salt and cracked black pepper."),

  RecentlyModel(
    105, 
    "Penne Arrabbiata", 
    13.00,  
    "https://bing.com/th?id=OSK.54f0c92474609909cad02226e535c41b",
    "This is italain classic is not spicy,fragrant,rich and hearty."),

  RecentlyModel(
    106,
    "Butter Chicken",
    16.00, 
    "https://bing.com/th?id=OSK.d7bebc4efe29fa3ef4f499220d522824",
    "Known traditionally as Murgh Makhani, this dish features tender."), 

  RecentlyModel( 
    107, 
    "Club Sandwich", 
    11.00, 
    "https://www.jocooks.com/wp-content/uploads/2020/10/club-sandwich-1-6.jpg",
    "A towering triple-decker masterpiece made with three slices of toasted artisanal white bread, crispy thick-cut applewood smoked bacon, crisp romaine lettuce, and a smooth spread of zesty lemon-infused mayonnaise."), 

  RecentlyModel( 
    108,
    "Beef Tacos", 
    10.50,  
    "https://bing.com/th?id=OSK.a69f34f2e4392e1a18f821d177b366ff",
    "A trio of authentic soft corn tortillas packed with lean ground beef seasoned in a proprietary blend of cumin, paprika, and lime juice. Topped with a vibrant pico de gallo, crumbled cotija cheese, pickled red onions, and served with a wedge of fresh lime for an extra citrus burst."),

  RecentlyModel( 
    109,
    "Vegetable Lasagna", 
    13.00,
    "https://bing.com/th?id=OSK.3d366fa5eb3ce8578ad8fac35a56edc2",
    "A vegetarian delight featuring multiple layers of wide pasta sheets, tender sautéed spinach, roasted zucchini, and herb-flecked ricotta cheese. Smothered in our signature slow-cooked marinara sauce and topped with a bubbling, golden-brown crust of mozzarella and parmesan cheeses."), 

  RecentlyModel(
    110,
    "Grilled Caesar Salad",
    12.00,  
    "https://images.unsplash.com/photo-1550304943-4f24f54ddde9?q=80&w=500",
    "A sophisticated twist on a classic."),

  RecentlyModel(
    111,
    "Iced Americano",
    4.0,
    "https://tse1.mm.bing.net/th/id/OIP.FZ1gPlLgvSNdAB4tI2eZsQHaH8?rs=1&pid=ImgDetMain&o=7&rm=3",
    "For the coffee purist: two shots of our ethically sourced, dark-roasted Arabica espresso are carefully poured over chilled filtered water and a generous scoop of artisanal ice cubes."),

  RecentlyModel(
    112,
    "Matcha Latte",
    5.5,
    "https://images.unsplash.com/photo-1515823064-d6e0c04616a7?q=80&w=500",
    "A vibrant and earthy beverage crafted from ceremonial-grade Japanese matcha whisked into a smooth paste and combined with perfectly steamed, velvety micro-foam milk."),

  RecentlyModel(
    113,
    "Fresh Orange Juice",
    4.5,
    "https://tse3.mm.bing.net/th/id/OIP.adftlHfKuxwTXf8SjPIvJQHaFj?rs=1&pid=ImgDetMain&o=7&rm=3",
    "Start your morning right with 100% pure ."),

  RecentlyModel(
    114,
    "Strawberry Smoothie",
    6.0,
    "https://tse4.mm.bing.net/th/id/OIP.PNKHms9_8CfkRhee18UYwwHaLH?rs=1&pid=ImgDetMain&o=7&rm=3",
    "A thick and creamy blend of sun-ripened organic strawberries, chilled Greek yogurt for a protein boost, and a touch of raw wildflower honey for sweetness. "),

  RecentlyModel(
    115,
    "Caramel Macchiato",
    5.75,
    "https://images.unsplash.com/photo-1485808191679-5f86510681a2?q=80&w=500",
    "A beautiful layered creation starting with sweet vanilla-infused syrup, followed by silky steamed milk and a cloud of foam, through which we pour two shots of rich espresso."),

  RecentlyModel(
    116,
    "Classic Lemonade",
    3.5,
    "https://tse1.mm.bing.net/th/id/OIP.ydiGmUq8-rmG5uwrnNf3-AHaLH?rs=1&pid=ImgDetMain&o=7&rm=3",
    "The ultimate summer refresher, made from scratch using freshly squeezed lemons, pure cane sugar, and filtered spring water."),

  RecentlyModel(
    117,
    "Iced Tea",
    4.5,
    "https://tse1.mm.bing.net/th/id/OIP.xB48LdOrAEKA_bBrd-7eBgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
    "An aromatic and cooling blend of premium black tea leaves, brewed to strength and sweetened with a touch of condensed milk for a creamy texture inspired by Southeast Asian recipes."),

  RecentlyModel(
    118,
    "Hot Chocolate",
    5.0,
    "https://th.bing.com/th/id/OIP.OWVh4hNHfwz3krXT4cs-eAHaLH?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3",
    "A decadent and warming treat made by melting premium 70% dark chocolate shavings into whole milk."),

  RecentlyModel(
    119,
    "Coca cola",
    1.0,
    "https://cdn.shopify.com/s/files/1/0372/4450/2149/products/4946406_coke-cola-origina-lata-12-oz-355-ml-011_994x994.jpg?v=1588181236",
    "With 350ml, original taste."),

  RecentlyModel(
    120,
    "Peach Iced Tea",
    4.0,
    "https://images.unsplash.com/photo-1556679343-c7306c1976bc?q=80&w=500",
    "We take high-quality black tea leaves and cold-brew them for 12 hours to minimize bitterness, then infuse the tea with a luscious, natural peach nectar."),

  RecentlyModel(
    121,
    "NY Cheesecake",
    7.50,
    "https://images.unsplash.com/photo-1533134242443-d4fd215305ad?q=80&w=500",
    "A thick, dense, and incredibly creamy slice of authentic New York-style cheesecake, built upon a buttery graham cracker crust."),

  RecentlyModel(
    122,
    "Chocolate Lava Cake",
    8.50,
    "https://images.unsplash.com/photo-1624353365286-3f8d62daad51?q=80&w=500",
    "The ultimate chocolate lover’s dream: a moist, dark chocolate sponge cake with a hidden secret."),

  RecentlyModel(
    123,
    "Tiramisu",
    8.00,
    "https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?q=80&w=500",
    "An elegant Italian dessert featuring delicate ladyfinger biscuits briefly soaked in a potent blend of espresso and coffee liqueur."),

  RecentlyModel(
    124,
    "Apple Pie",
    6.50,
    "https://bing.com/th?id=OSK.975830c97529526049821f8015ef44f7",
    "A slice of pure nostalgia, featuring a flaky, Honeycrisp apples, tossed in a fragrant blend of Ceylon cinnamon, nutmeg, and brown sugar, then baked until the juices are bubbling."),

  RecentlyModel(
    125,
    "Red Velvet Cupcake",
    4.50,
    "https://images.unsplash.com/photo-1614707267537-b85aaf00c4b7?q=80&w=500",
    "A moist and tender cocoa-infused cake with a striking crimson hue, topped with a tall swirl of our signature tangy cream cheese frosting. Each cupcake is finished with a delicate sprinkle of red velvet cake crumbs for a sophisticated and classic look."),

  RecentlyModel(
    126,
    "Choco-Chip Cookies",
    3.50,
    "https://bing.com/th?id=OSK.042b9918a99961a054701b333bc353a4",
    "Our cookies are baked fresh hourly to ensure they remain soft and chewy in the center with slightly crisp edges. They are loaded with a mix of semi-sweet chocolate chunks and milk chocolate chips, with a tiny pinch of sea salt on top to enhance the chocolate flavor."),

  RecentlyModel(
    127,
    "Mango Sticky Rice",
    7.00,
    "https://th.bing.com/th/id/R.682ca2c6e951493de540951954e3928e?rik=b82Y%2fFIuvSPfqQ&pid=ImgRaw&r=0",
    "A beloved Thai classic featuring warm, glutinous 'sticky' rice steamed with sweetened coconut milk and salted coconut cream sauce."),

  RecentlyModel(
    128,
    "Creme Brulee",
    9.00,
    "https://images.unsplash.com/photo-1470124182917-cc6e71b22ecc?q=80&w=500",
    "A silky-smooth Madagascan vanilla bean custard that is chilled to perfection."),

  RecentlyModel(
    129,
    "Fudge Brownie",
    5.50,
    "https://bing.com/th?id=OSK.d9137687ee179863a1614e5f7ca521b3",
    "A dense, fudgy, and intensely chocolatey square brownie made with real Dutch-process cocoa and melted butter."),

  RecentlyModel(
    130,
    "Banana Split",
    9.50,
    "https://th.bing.com/th/id/R.9945fc70af1f73f04041a514a05f3111?rik=Qgm9wsuy4aBdBQ&pid=ImgRaw&r=0",
    "An extravagant sundae built around a fresh banana split lengthwise. It features three large scoops of ice cream—strawberry, chocolate, strawberry topping."),

];