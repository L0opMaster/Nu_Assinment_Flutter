import 'package:flutter/material.dart';
import 'package:monkey_food_app/common_widgets/detial_screen.dart';
import 'package:monkey_food_app/model/popular.dart';

class PopularDetial extends StatefulWidget {
  final Popular popularDetial;
  const PopularDetial({super.key, required this.popularDetial});

  @override
  State<PopularDetial> createState() => _PopularDetialState();
}

class _PopularDetialState extends State<PopularDetial> {
  @override
  Widget build(BuildContext context) {
    final popular = widget.popularDetial;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.popularDetial.title),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: DetialScreen(
        title: popular.title,
        image: popular.image,
        price: popular.price,
        description: popular.description,
      ),
    );
  }
}
