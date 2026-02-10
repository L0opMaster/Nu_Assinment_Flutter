import 'package:flutter/material.dart';
import 'package:monkey_food_app/common_widgets/detial_screen.dart';
import 'package:monkey_food_app/model/recently_model.dart';

class RecentlyDetail extends StatefulWidget {
  final RecentlyModel recently;
  const RecentlyDetail({super.key, required this.recently});

  @override
  State<RecentlyDetail> createState() => _RecentlyDetailState();
}

class _RecentlyDetailState extends State<RecentlyDetail> {
  @override
  Widget build(BuildContext context) {
    final recently = widget.recently;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recently.title),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: DetialScreen(
        title: recently.title,
        image: recently.image,
        price: recently.price,
        description: recently.description,
      ),
    );
  }
}
