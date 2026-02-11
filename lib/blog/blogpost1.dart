import 'package:flutter/material.dart';

class BlogPost1 extends StatelessWidget {
  const BlogPost1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bus travel with a pet'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bus travel with a pet',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.0),
              Image.asset(
                'web/icons/blog1.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'Traveling by bus with your pet can be a fun and exciting experience, but it takes some preparation beforehand for a comfortable journey. First of all, we recommend that you consult the bus company to find out what the pet policy of the bus company you will travel to.\nBuses are mostly not suitable vehicles for carrying pets, and if the company does not have a special permission, according to the Road Transport Regulation, the pet may have to be transported in the luggage compartments in its special cage. We do not recommend carrying your pet in this way, especially on long trips, as there may not be enough air and oxygen in the luggage compartments.',
                style: TextStyle(fontSize: 18.0),
              ),
              SizedBox(height: 16.0),
              Text(
                'Take care of your pets needs during breaks',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.0),
              Image.asset(
                'web/icons/blog1köpke.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'Take care to meet your pets toilet needs when taking a break on long bus journeys.Give your pet water and food, but be careful not to feed him on the go.',
                style: TextStyle(
                  fontSize: 18.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
