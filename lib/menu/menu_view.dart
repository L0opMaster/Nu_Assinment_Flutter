import 'package:flutter/material.dart';
import 'package:monkey_food_app/menu/menu_list.dart';
import 'package:monkey_food_app/model/beverage_model.dart';
import 'package:monkey_food_app/model/dessert_model.dart';
import 'package:monkey_food_app/model/food_model.dart';
import 'package:monkey_food_app/model/promotion.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  final List<Map<String, String>> menuItems = const [
    {
      "title": "Food",
      "items": "120 Items",
      "image": "assets/images/item_1.png",
    },
    {
      "title": "Beverages",
      "items": "220 Items",
      "image": "assets/images/menu_2.png",
    },
    {
      "title": "Desserts",
      "items": "155 Items",
      "image": "assets/images/menu_3.png",
    },
    {
      "title": "Promotions",
      "items": "30 Items",
      "image": "assets/images/menu_4.png",
    },
  ];

  List _getProductsByCategory(String title) {
    switch (title) {
      case 'Food':
        return food;
      case 'Beverages':
        return beverage;
      case 'Desserts':
        return dessert;
      case 'Promotions':
        return promotion;
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(width: 100, color: const Color(0xFFFC702F)),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Menu",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A4B4D),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.shopping_cart,
                          color: Color(0xFF4A4B4D),
                        ),
                      ),
                    ],
                  ),
                ),
                // SEARCH BAR 
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Container(
                    width: double.maxFinite,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(width: 1, color: Colors.black54),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 10, right: 20),
                      child: Row(
                        children: [
                          Icon(Icons.search),
                          SizedBox(width: 30),
                          Text(
                            'Search food',
                            style: TextStyle(
                              color: Colors.grey[800],
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 100),
                    itemCount: menuItems.length,
                    itemBuilder: (context, index) {
                      return _buildMenuListItem(menuItems[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuListItem(Map<String, String> data) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(left: 30, right: 20, bottom: 25),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          InkWell(
            onTap: () {
              final items = _getProductsByCategory(data['title']!);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MenuList(item: items, title: data['title']!),
                ),
              );
            },

            child: Container(
              margin: const EdgeInsets.only(left: 40),
              padding: const EdgeInsets.only(left: 60, right: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(50),
                  right: Radius.circular(15),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['title']!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A4B4D),
                        ),
                      ),
                      Text(
                        data['items']!,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: Color(0xFFFC702F),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  data['image'].toString(),
                  fit: BoxFit.cover,
                  width: 40,
                  height: 40,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(child: Icon(Icons.error));
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
