import 'package:flutter/material.dart';

class BusSeatSelectionPage extends StatefulWidget {
  @override
  _BusSeatSelectionPageState createState() => _BusSeatSelectionPageState();
}

class _BusSeatSelectionPageState extends State<BusSeatSelectionPage> {
  List<bool> _seatSelections = List.generate(38, (index) => false);
  Color _seatColor = Colors.grey; // default seat color

  void _showSelectedSeats() {
    List<int> selectedSeats = [];
    for (int i = 0; i < _seatSelections.length; i++) {
      if (_seatSelections[i]) {
        selectedSeats.add(i + 1);
      }
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SelectedSeatsPage(selectedSeats: selectedSeats),
      ),
    );
  }

  void _selectSeatColor(bool isBoy) {
    setState(() {
      _seatColor = isBoy ? Colors.blue : Colors.pink;
    });
  }

  double _calculateTotalPrice(List<int> selectedSeats) {
    // Burada seçilen koltuklara göre toplam tutarı hesaplayabilirsiniz
    // Örnek bir hesaplama yapalım, her koltuk 20 birim fiyat olsun
    double seatPrice = 20.0;
    double totalPrice = seatPrice * selectedSeats.length;
    return totalPrice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bus Seat Selection'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Select your gender to choose your seat color:'),
            SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _selectSeatColor(true),
                  child: Text('Man'),
                ),
                SizedBox(width: 16.0),
                ElevatedButton(
                  onPressed: () => _selectSeatColor(false),
                  child: Text('Woman'),
                ),
              ],
            ),
            SizedBox(height: 32.0),
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _seatSelections.length + 2,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 16.0,
                  crossAxisSpacing: 16.0,
                ),
                itemBuilder: (BuildContext context, int index) {
                  if (index == 2 ||
                      index == 7 ||
                      index == 12 ||
                      index == 17 ||
                      index == 22 ||
                      index == 27 ||
                      index == 32) {
                    // This is where the corridor will be
                    return Container();
                  }
                  int seatIndex = index;
                  if (index > 2) {
                    seatIndex--;
                  }
                  if (index > 7) {
                    seatIndex--;
                  }
                  if (index > 12) {
                    seatIndex--;
                  }
                  if (index > 17) {
                    seatIndex--;
                  }
                  if (index > 22) {
                    seatIndex--;
                  }
                  if (index > 27) {
                    seatIndex--;
                  }
                  if (index > 32) {
                    seatIndex--;
                  }

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _seatSelections[seatIndex] =
                            !_seatSelections[seatIndex];
                      });
                    },
                    child: Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                        color: _seatSelections[seatIndex]
                            ? _seatColor.withOpacity(0.7)
                            : _seatColor,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Center(
                        child: Text(
                          '${seatIndex + 1}',
                          style: TextStyle(
                            color: _seatSelections[seatIndex]
                                ? Colors.black
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showSelectedSeats,
        child: Icon(Icons.check),
      ),
    );
  }
}

class SelectedSeatsPage extends StatelessWidget {
  final List<int> selectedSeats;

  SelectedSeatsPage({required this.selectedSeats});

  @override
  Widget build(BuildContext context) {
    double totalPrice = _calculateTotalPrice(selectedSeats);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('web/icons/payarka.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Selected seats:',
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.pink,
                          ),
                        ),
                        SizedBox(height: 16.0),
                        Text(
                          selectedSeats.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 32.0),
                        Text(
                          'Total Price:',
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.pink,
                          ),
                        ),
                        SizedBox(height: 16.0),
                        Text(
                          '${totalPrice.toStringAsFixed(2)} ₺',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 16.0),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton.extended(
              onPressed: () {
                Navigator.pushNamed(context, '/payment');
              },
              label: Text('Pay Now'),
              icon: Icon(Icons.payment),
              backgroundColor: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }

  double _calculateTotalPrice(List<int> selectedSeats) {
    double seatPrice = 50.0;
    double totalPrice = seatPrice * selectedSeats.length;
    return totalPrice;
  }
}
