import 'package:flutter/material.dart';
import 'package:monkey_food_app/common_widgets/detial_screen.dart';

import 'package:monkey_food_app/model/offer_model.dart';


class OfferDetial extends StatefulWidget {
  final OfferModel offerModel;
  const OfferDetial({super.key, required this.offerModel});

  @override
  State<OfferDetial> createState() => _OfferDetialState();
}

class _OfferDetialState extends State<OfferDetial> {
  @override
  Widget build(BuildContext context) {
    final mostpopular = widget.offerModel;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.offerModel.title),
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
