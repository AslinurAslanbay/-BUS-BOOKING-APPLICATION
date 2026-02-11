import 'package:flutter/material.dart';

class timepage extends StatefulWidget {
  const timepage({Key? key}) : super(key: key);
  @override
  _timepageState createState() => _timepageState();
}

class _timepageState extends State<timepage> {
  TimeOfDay _timeOfDay = TimeOfDay.now();
  void _showTimePicker() {
    showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    ).then((value) {
      setState(() {
        _timeOfDay = value!;
      });
    });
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
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                _timeOfDay.format(context).toString(),
                style: TextStyle(fontSize: 30),
              ),
              MaterialButton(
                onPressed: _showTimePicker,
                child: const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('Pick Time',
                      style: TextStyle(color: Colors.white, fontSize: 30)),
                ),
                color: Colors.pink,
              ),
              TextButton.icon(
                label: Text('Next', style: TextStyle(color: Colors.white)),
                icon: Icon(Icons.arrow_right, color: Colors.white),
                onPressed: () {
                  Navigator.pushNamed(context, "/bus");
                },
                style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all<Color>(Colors.pink),
                ),
              )
            ],
          ),
        ));
  }
}
