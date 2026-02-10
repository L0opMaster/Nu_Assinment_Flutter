// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:monkey_food_app/common_widgets/detial_screen.dart';

// ignore: must_be_immutable
class MenuDetail extends StatefulWidget {
  String description;
  String image;
  double price;
  String title;
  MenuDetail({
    Key? key,
    required this.description,
    required this.image,
    required this.price,
    required this.title,
  }) : super(key: key);

  @override
  State<MenuDetail> createState() => _MenuDetailState();
}

class _MenuDetailState extends State<MenuDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        centerTitle: true,
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: DetialScreen(
        description: widget.description,
        image: widget.image,
        price: widget.price,
        title: widget.title,
      ),
    );
  }
}
