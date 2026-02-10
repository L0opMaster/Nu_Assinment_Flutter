import 'package:flutter/material.dart';
import 'package:monkey_food_app/common_widgets/detial_screen.dart';
import 'package:monkey_food_app/model/mostpopular.dart';

class MostPopularDetial extends StatefulWidget {
  final Mostpopular mostpopular;
  const MostPopularDetial({super.key, required this.mostpopular});

  @override
  State<MostPopularDetial> createState() => _MostPopularDetialState();
}

class _MostPopularDetialState extends State<MostPopularDetial> {
  @override
  Widget build(BuildContext context) {
    final mostpopular = widget.mostpopular;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mostpopular.title),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: DetialScreen(
        title: mostpopular.title,
        image: mostpopular.image,
        price: mostpopular.price,
        description: mostpopular.description,
      ),
    );
  }
}
