import 'package:flutter/material.dart';

class NotificationV extends StatefulWidget {
  const NotificationV({super.key});

  @override
  State<NotificationV> createState() => _PaymentState();
}

class _PaymentState extends State<NotificationV> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text('Notification'),
      ),
    );
  }
}
