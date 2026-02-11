import 'package:example/LoginPage.dart';
import 'package:example/contactuspage.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _selectedOption1;
  String? _selectedOption2;
  final _formKey = GlobalKey<FormState>();

  final List<String> cities = [
    "Adana",
    "Adıyaman",
    "Afyonkarahisar",
    "Ağrı",
    "Amasya",
    "Ankara",
    "Antalya",
    "Artvin",
    "Aydın",
    "Balıkesir",
    "Bartın",
    "Batman",
    "Bayburt",
    "Bilecik",
    "Bingöl",
    "Bitlis",
    "Bolu",
    "Burdur",
    "Bursa",
    "Çanakkale",
    "Çankırı",
    "Çorum",
    "Denizli",
    "Diyarbakır",
    "Düzce",
    "Edirne",
    "Elazığ",
    "Erzincan",
    "Erzurum",
    "Eskişehir",
    "Gaziantep",
    "Giresun",
    "Gümüşhane",
    "Hakkari",
    "Hatay",
    "Iğdır",
    "Isparta",
    "İstanbul",
    "İzmir",
    "Kahramanmaraş",
    "Karabük",
    "Karaman",
    "Kars",
    "Kastamonu",
    "Kayseri",
    "Kırıkkale",
    "Kırklareli",
    "Kırşehir",
    "Kilis",
    "Kocaeli",
    "Konya",
    "Kütahya",
    "Malatya",
    "Manisa",
    "Mardin",
    "Mersin",
    "Muğla",
    "Muş",
    "Nevşehir",
    "Niğde",
    "Ordu",
    "Osmaniye",
    "Rize",
    "Sakarya",
    "Siirt",
    "Sinop",
    "Sivas",
    "Şanlıurfa",
    "Şırnak",
    "Tekirdağ",
    "Tokat",
    "Trabzon",
    "Tunceli",
    "Uşak",
    "Van",
    "Yalova",
    "Yozgat",
    "Zonguldak"
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ticketix',
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: GestureDetector(
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
              child: const Center(
                child: Text('Ticketix'),
              ),
            ),
            backgroundColor: Colors.pink,
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Cities'),
                Tab(text: 'Blog'),
                Tab(text: 'Settings'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              Column(
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'Select the city you want to go to',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        DropdownButton<String>(
                          value: _selectedOption1,
                          hint: Text('From where'),
                          onChanged: (String? value) {
                            setState(() {
                              _selectedOption1 = value!;
                              print(_selectedOption1! + " selected");
                            });
                          },
                          items: cities.map((String option) {
                            return DropdownMenuItem<String>(
                              value: option,
                              child: Text(option),
                            );
                          }).toList(),
                        ),
                        DropdownButton<String>(
                          value: _selectedOption2,
                          hint: Text('To where'),
                          onChanged: (String? value) {
                            setState(() {
                              _selectedOption2 = value!;
                              print(_selectedOption2! + " selected");
                            });
                          },
                          items: cities.map((String option) {
                            return DropdownMenuItem<String>(
                              value: option,
                              child: Text(option),
                            );
                          }).toList(),
                        ),
                        TextButton.icon(
                          label: Text('Next',
                              style: TextStyle(color: Colors.white)),
                          icon: Icon(Icons.arrow_right, color: Colors.white),
                          onPressed: () {
                            Navigator.pushNamed(context, "/calendar");
                          },
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all<Color>(Colors.pink),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              ListView(
                children: [
                  ListTile(
                    leading: Image.asset('web/icons/blog1kapak.png',
                        width: 70, height: 70),
                    title: Text('Bus Travel With A Pet',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text(
                        'Tips and tricks for traveling with your furry friend',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost1");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/blog2kapak.png',
                        width: 70, height: 70),
                    title: Text('Places to Visit Near Istanbul',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text(
                        'Explore the hidden gems just outside the city',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost2");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/blog3kapak.png',
                        width: 70, height: 70),
                    title: Text('Books to Read on Long Bus Journeys',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text(
                        'Stay entertained and engaged during your travels',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost3");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/blog4kapak.png',
                        width: 70, height: 70),
                    title: Text('Advice for Long Bus Journeys',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text('Maximize your comfort and minimize stress',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost4");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/blog5kapak.png',
                        width: 70, height: 70),
                    title: Text('Things to Know for First-Time Bus Travelers',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text(
                        'Prepare for your first bus journey with confidence',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost5");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/blog6kapak.png',
                        width: 70, height: 70),
                    title: Text(
                        'Activities for a Productive Holiday with Your Child',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    subtitle: Text(
                        'Fun and educational ideas for quality family time',
                        style: TextStyle(fontSize: 14.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost6");
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Image.asset('web/icons/b7kapak.png',
                        width: 70, height: 70),
                    title: Text(
                        'Getting Lost in the Enchanting World of Bus Journeys',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20.0)),
                    trailing: Icon(Icons.arrow_forward, color: Colors.pink),
                    onTap: () {
                      Navigator.pushNamed(context, "/blogpost7");
                    },
                  ),
                ],
              ),
              ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.pink),
                    title: Text('Contact Us'),
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => contactuspage(
                            loggedInUserEmail: '',
                          ),
                        ),
                      );
                    },
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.logout, color: Colors.pink),
                    title: Text('Log Out'),
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/',
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(
      String title, String subtitle, IconData iconData, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(
              iconData,
              color: color,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(subtitle),
        ),
      ),
    );
  }
}
