import 'package:flutter/material.dart';

class DetialScreen extends StatefulWidget {
  final String image;
  final String title;
  final String description;
  final double price;
  const DetialScreen({
    super.key,
    required this.description,
    required this.image,
    required this.price,
    required this.title,
  });

  @override
  State<DetialScreen> createState() => _DetialScreenState();
}

class _DetialScreenState extends State<DetialScreen> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              widget.image,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text('${widget.title}', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text(
                    '\$${widget.price}',
                    style: TextStyle(
                      fontSize: 18,
                      color: const Color(0xFFFC702F),
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(height: 2, thickness: 1),
                  SizedBox(height: 20),
                  Text(
                    'Description',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.maxFinite,
                    child: Text(
                      ' ${widget.description}',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (count > 0) {
                            setState(() {
                              count--;
                            });
                          }
                        },
                        icon: Icon(Icons.remove_circle_outline),
                      ),
                      Text('$count'),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                        },
                        icon: Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: ElevatedButton.icon(
                onPressed: () {},
                label: Text('Add to cart'),
                icon: Icon(Icons.shopping_cart),
              ),
            ),

            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
