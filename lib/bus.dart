import 'package:flutter/material.dart';

class BusSelectionScreen extends StatefulWidget {
  @override
  _BusSelectionScreenState createState() => _BusSelectionScreenState();
}

class _BusSelectionScreenState extends State<BusSelectionScreen> {
  final List<String> busNames = [
    'Koç Trip',
    'Seheryeli Trip',
    'Arguvan Trip',
    'Kamil Trip',
    'Nilufer Trip',
    'Varan Trip',
    'Pamukkale Trip',
    'Ulusoy Trip',
    'Metro Trip',
    'Topçam Trip',
    'Erova Trip',
    'Anadolu Trip',
    'Has Trip',
    'Petrol Trip',
    'Erektaş Trip',
    'Esedaş Trip',
    'Güney Akdeniz Trip',
    'Efe Trip',
  ];

  String selectedBusName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Bus'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton(
              hint: Text('Select Bus'),
              value: selectedBusName.isEmpty ? null : selectedBusName,
              onChanged: (value) {
                setState(() {
                  selectedBusName = value.toString();
                });
              },
              items: busNames
                  .map(
                    (busName) => DropdownMenuItem(
                      value: busName,
                      child: Text(busName),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 20),
            selectedBusName.isEmpty
                ? SizedBox.shrink()
                : BusOptionDetailScreen(selectedBusName: selectedBusName),
            TextButton.icon(
              label: Text('Next', style: TextStyle(color: Colors.white)),
              icon: Icon(Icons.arrow_right, color: Colors.white),
              onPressed: () {
                Navigator.pushNamed(context, "/availableSeats");
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.pink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BusOptionDetailScreen extends StatelessWidget {
  final String selectedBusName;

  BusOptionDetailScreen({required this.selectedBusName});

  final Map<String, BusOption> busOptions = {
    'Koç Trip': BusOption(
      busName: 'Koç Trip',
      rating: 3.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Seheryeli Trip': BusOption(
      busName: 'Seheryeli Trip',
      rating: 2.5,
      hasWifi: false,
      hasAirConditioning: true,
    ),
    'Arguvan Trip': BusOption(
      busName: 'Arguvan Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Kamil Trip': BusOption(
      busName: 'Kamil Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: false,
    ),
    'Nilufer Trip': BusOption(
      busName: 'Nilufer Trip',
      rating: 3.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Varan Trip': BusOption(
      busName: 'Varan Trip',
      rating: 1.5,
      hasWifi: false,
      hasAirConditioning: false,
    ),
    'Pamukkale Trip': BusOption(
      busName: 'Pamukkale Trip',
      rating: 2.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Ulusoy Trip': BusOption(
      busName: 'Ulusoy Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Metro Trip': BusOption(
      busName: 'Metro Trip',
      rating: 4.5,
      hasWifi: false,
      hasAirConditioning: true,
    ),
    'Topçam Trip': BusOption(
      busName: 'Topçam Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: false,
    ),
    'Erova Trip': BusOption(
      busName: 'Erova Trip',
      rating: 4.5,
      hasWifi: false,
      hasAirConditioning: true,
    ),
    'Anadolu Trip': BusOption(
      busName: 'Anadolu Trip',
      rating: 3.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Has Trip': BusOption(
      busName: 'Has Trip',
      rating: 5.0,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Petrol Trip': BusOption(
      busName: 'Petrol Trip',
      rating: 3.5,
      hasWifi: false,
      hasAirConditioning: false,
    ),
    'Erektaş Trip': BusOption(
      busName: 'Erektaş Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
    'Esedaş Trip': BusOption(
      busName: 'Esedaş Trip',
      rating: 2.5,
      hasWifi: true,
      hasAirConditioning: false,
    ),
    'Güney Akdeniz Trip': BusOption(
      busName: 'Güney Akdeniz Trip',
      rating: 4.5,
      hasWifi: false,
      hasAirConditioning: true,
    ),
    'Efe Trip': BusOption(
      busName: 'Efe Trip',
      rating: 4.5,
      hasWifi: true,
      hasAirConditioning: true,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final busOption = busOptions[selectedBusName]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rating:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          '${busOption.rating}',
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 10),
        Text(
          'Wi-Fi:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          '${busOption.hasWifi ? 'Available' : 'Not available'}',
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 10),
        Text(
          'Air Conditioning:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          '${busOption.hasAirConditioning ? 'Available' : 'Not available'}',
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}

class BusOption {
  final String busName;
  final double rating;
  final bool hasWifi;
  final bool hasAirConditioning;

  BusOption({
    required this.busName,
    required this.rating,
    required this.hasWifi,
    required this.hasAirConditioning,
  });
}
