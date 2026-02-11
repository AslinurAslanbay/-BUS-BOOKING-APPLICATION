import 'package:example/blog/blogpost7.dart';
import 'package:example/paymentPage.dart';
import 'package:example/paymentcopletepage.dart';
import 'package:example/seats.dart';
import 'package:example/timepage.dart';
import 'package:flutter/material.dart';
import 'HomePage.dart';
import 'LoginPage.dart';
import 'SignupPage.dart';
import 'bus.dart';
import 'calendarpage.dart';
import 'contactuspage.dart';

import 'blog/blogpost1.dart';
import 'blog/blogpost2.dart';
import 'blog/blogpost3.dart';
import 'blog/blogpost4.dart';
import 'blog/blogpost5.dart';
import 'blog/blogpost6.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized;
  await Firebase.initializeApp;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var firstDay;
    var rowHeight;
    var focusedDay;
    var lastDay;
    var headerStyle;
    var locale;
    var onDaySelected;
    var availableGestures;
    var selectedDayPredicate;

    var selectedSeats;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Authentication Demo',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/signup': (context) => SignupPage(),
        '/home': (context) => HomePage(),
        '/calendar': (context) => calendarpage(),
        '/time': (context) => timepage(),
        '/bus': (context) => BusSelectionScreen(),
        '/availableSeats': (context) => BusSeatSelectionPage(),
        '/users': (context) => contactuspage(
              loggedInUserEmail: '',
            ),
        '/payment': (context) => PaymentScreen(),
        '/blogpost1': (context) => BlogPost1(),
        '/blogpost2': (context) => BlogPost2(),
        '/blogpost3': (context) => BlogPost3(),
        '/blogpost4': (context) => BlogPost4(),
        '/blogpost5': (context) => BlogPost5(),
        '/blogpost6': (context) => BlogPost6(),
        '/blogpost7': (context) => BlogPost7(),
        '/endpage': (context) => PaymentCompletePage(),
        '/seat': (context) => SelectedSeatsPage(selectedSeats: selectedSeats),
      },
    );
  }
}
