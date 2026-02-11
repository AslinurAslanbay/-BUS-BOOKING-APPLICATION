import 'package:flutter/material.dart';

class BlogPost4 extends StatelessWidget {
  const BlogPost4({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Advice for long bus journeys'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.0),
              Text(
                'Long bus journeys are inevitable for those who love to travel. Offering affordable prices and wide routes, buses are indispensable for intercity travel. However, long journeys can be boring and challenging at times. We have also made a few suggestions that can make your travels more comfortable.',
                style: TextStyle(fontSize: 18.0),
              ),
              SizedBox(height: 16.0),
              Text(
                'Choose comfortable clothes',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.0),
              Text(
                '*It is important to be comfortable during long trips.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                '*Wide and breathable clothes make the journey more comfortable.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                '*Keep spare clothes with you, you can change them when necessary.',
                style: TextStyle(fontSize: 18.0),
              ),
              SizedBox(height: 16.0),
              Text(
                'Consume light meals before the trip',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '*Heavy meals can cause stomach problems and discomfort.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                '*You can prevent stomach ailments by consuming light meals.',
                style: TextStyle(fontSize: 18.0),
              ),
              Image.asset(
                'web/icons/blog4.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
