import 'package:flutter/material.dart';

class BlogPost5 extends StatelessWidget {
  const BlogPost5({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Things to know for first-time bus travelers'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.0),
              Text(
                '1- Buying a ticket:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'By purchasing your ticket in advance, you can choose the seat number you want and plan your journey more comfortably. Buying bus tickets online is the fastest and easiest method.',
                style: TextStyle(
                  fontSize: 18.0,
                ),
              ),
              SizedBox(height: 16.0),
              Text(
                '2- Baggage allowance and restrictions:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Baggage allowance and restrictions of bus companies may vary. Before you travel, check your companys baggage policy and prepare your belongings accordingly.',
                style: TextStyle(fontSize: 18.0),
              ),
              Image.asset(
                'web/icons/b5-1.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                '3- Preparation before the trip:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Neck pillows, headphones, water, snacks and personal hygiene items are the main things you need to take with you for your comfort on long-term bus journeys.',
                style: TextStyle(fontSize: 18.0),
              ),
              Image.asset(
                'web/icons/b5-2.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              Text(
                '4- Seat selection:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Seat selection is important for the comfort of the journey. If you prefer the glass side, you can watch the view and have more movement space from the corridor.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                '5- Getting to the bus terminal early:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Being at the terminal at the start of your journey saves time for ticketing and baggage delivery. It is also recommended that you be at the terminal at least 30 minutes before the bus departure time.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                '6- Identity and ticket control:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'While getting on the bus, ID and ticket control can be done by the driver or attendant. Therefore, keep your ID and ticket with you during the journey.',
                style: TextStyle(fontSize: 18.0),
              ),
              Image.asset(
                'web/icons/b5-3.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              Text(
                '7- Charging of electronic devices:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                  'Buses usually have power outlets or USB charging points. For this reason, it is important to check the charge of your electronic devices during your trip. Do not forget to take your chargers and powerbanks with you.',
                  style: TextStyle(fontSize: 18.0)),
              Text(
                '8- Entertainment during the trip:',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                  'You can read a book, listen to music, watch movies or play games to avoid getting bored on long bus journeys. You can have a fun journey by taking your mobile phone, tablet or laptop with you.This item is especially important for passengers with children to keep their children entertained and have a pleasant time.',
                  style: TextStyle(fontSize: 18.0)),
              Image.asset(
                'web/icons/b5-4.png', // Change this to your image file name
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
