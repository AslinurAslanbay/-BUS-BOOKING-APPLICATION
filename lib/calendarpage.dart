import 'package:flutter/material.dart';

class calendarpage extends StatefulWidget {
  const calendarpage({Key? key}) : super(key: key);
  @override
  _calendarpageState createState() => _calendarpageState();
}

class _calendarpageState extends State<calendarpage> {
  DateTime _dateTime = DateTime.now();

  void _showDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2025),
    );
    if (pickedDate != null) {
      setState(() {
        _dateTime = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              '${_dateTime.day} / ${_dateTime.month} / ${_dateTime.year}',
              style: TextStyle(fontSize: 20),
            ),
            MaterialButton(
              onPressed: _showDatePicker,
              color: Colors.pink,
              child: const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'Choose Date',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                ),
              ),
            ),
            TextButton.icon(
              label: Text('Next', style: TextStyle(color: Colors.white)),
              icon: Icon(Icons.arrow_right, color: Colors.white),
              onPressed: () {
                Navigator.pushNamed(context, "/time");
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.pink),
              ),
            )
          ],
        ),
      ),
    );
  }
}
