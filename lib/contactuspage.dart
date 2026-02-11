import 'package:flutter/material.dart';

class contactuspage extends StatelessWidget {
  final String loggedInUserEmail;

  contactuspage({required this.loggedInUserEmail});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Contact Us',
          style: TextStyle(
            color: Colors.pink, // Change color to your desired value
          ),
        ),
        backgroundColor: Color.fromARGB(255, 243, 238, 238),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.pink,
          ),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: InkWell(
              onTap: () {
                // Code for the first option
              },
              child: Container(
                color: Colors.pink,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 24.0,
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        'Location',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.0,
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Text(
                        'Mimar Sinan Street , Acar St. , Hilal neighbourhood 17/2, Üsküdar /İstanbul',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.0,
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Icon(
                        Icons.phone_in_talk_rounded,
                        color: Colors.white,
                        size: 24.0,
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        'Contact Number',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.0,
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Text(
                        '+90 (553) 456-7890',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                // Code for the second option
              },
              child: Container(
                color: Color.fromARGB(255, 251, 235, 253),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(
                        image: AssetImage('web/icons/pinkbus.jpg'),
                        fit: BoxFit.fill,
                        width: 572.0,
                        height: 313.2,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
