import 'package:flutter/material.dart';
import 'package:monkey_food_app/home/mostpopular.dart';
import 'package:monkey_food_app/home/popular_detial.dart';
import 'package:monkey_food_app/home/recently_detail.dart';
import 'package:monkey_food_app/model/mostpopular.dart';
import 'package:monkey_food_app/model/popular.dart';
import 'package:monkey_food_app/model/recently_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
      "items": "25 Items",
      "image": "assets/images/menu_4.png",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Good mornig Luffy',
          style: TextStyle(color: Colors.black, fontSize: 25),
        ),
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Icon(Icons.shopping_cart, size: 25, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              Text('Delivery to'),
              SizedBox(height: 10),
              Row(
                children: [
                  Text('Current Location', style: TextStyle(fontSize: 18)),
                  Icon(Icons.arrow_drop_down, color: Color(0xFFFC702F)),
                ],
              ),
              SizedBox(height: 10),
              _buildSearchBar(),
              SizedBox(height: 10),
              _buildMenuscroll(),
              SizedBox(height: 10),
              _buildPopularFood(),
              SizedBox(height: 10),
              _buildMostPopularFood(),
              SizedBox(height: 10),
              _buildRecently(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecently() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recently Item', style: TextStyle(fontSize: 20)),
            Text(
              'see more',
              style: TextStyle(fontSize: 12, color: Color(0xFFFC702F)),
            ),
          ],
        ),
        SizedBox(height: 15),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          itemCount: recently.length,
          itemBuilder: (context, index) {
            final re = recently[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecentlyDetail(recently: re),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: Color(0xFF000000).withOpacity(0.23),
                              offset: Offset(8, 0),
                              blurRadius: 19,
                              spreadRadius: -4,
                            ),
                          ],
                        ),
                        child: Image.network(
                          re.image,
                          width: 140,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(child: Icon(Icons.error));
                          },
                        ),
                      ),
                      SizedBox(width: 50),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            re.title,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),

                          Text('\$${re.price}'),
                          SizedBox(height: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMostPopularFood() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Most Popular Food', style: TextStyle(fontSize: 20)),
            Text(
              'see more',
              style: TextStyle(fontSize: 12, color: Color(0xFFFC702F)),
            ),
          ],
        ),
        SizedBox(height: 15),
        SizedBox(
          width: double.maxFinite,
          height: 110,
          child: ListView.builder(
            // physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: mostpopular.length,
            itemBuilder: (context, index) {
              final item = mostpopular[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MostPopularDetial(mostpopular: item),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        child: Image.network(
                          item.image,
                          fit: BoxFit.cover,
                          width: 90,
                          height: 90,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(child: Icon(Icons.error));
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10.0, left: 10),
                      child: Text(item.title),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPopularFood() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Popular Food', style: TextStyle(fontSize: 20)),
            Text(
              'see more',
              style: TextStyle(fontSize: 12, color: Color(0xFFFC702F)),
            ),
          ],
        ),
        SizedBox(height: 15),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: popular.length,
          itemBuilder: (context, index) {
            final item = popular[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PopularDetial(popularDetial: item),
                  ),
                );
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      child: Image.network(
                        item.image,
                        fit: BoxFit.cover,
                        width: double.maxFinite,
                        height: 250,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(child: Icon(Icons.error));
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                      bottom: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.title, style: TextStyle(fontSize: 18)),
                        Text('\$${item.price}', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenuscroll() {
    return SizedBox(
      width: double.maxFinite,
      height: 90,
      child: ListView.builder(
        // physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index] as Map<String, dynamic>;
          return Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Image.asset(
                item['image'],
                fit: BoxFit.cover,
                width: 90,
                height: 90,
                errorBuilder: (context, error, stackTrace) {
                  return Center(child: Icon(Icons.error));
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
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
    );
  }
}
