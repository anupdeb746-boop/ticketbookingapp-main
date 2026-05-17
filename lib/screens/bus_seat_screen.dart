import 'package:flutter/material.dart';
import 'passenger_screen.dart';

class BusSeatScreen extends StatefulWidget {
  final String busName;
  final String from;
  final String to;

  const BusSeatScreen({
    super.key,
    required this.busName,
    required this.from,
    required this.to,
  });

  @override
  State<BusSeatScreen> createState() => _BusSeatScreenState();
}

class _BusSeatScreenState extends State<BusSeatScreen> {
  List<String> selectedSeats = [];

  void toggleSeat(String seat) {
    setState(() {
      if (selectedSeats.contains(seat)) {
        selectedSeats.remove(seat);
      } else {
        selectedSeats.add(seat);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.busName),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.deepOrange],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "Select Your Seats",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Selected: ${selectedSeats.join(", ")}",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: 20,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),

                itemBuilder: (context, index) {
                  String seat = "A${index + 1}";
                  bool isSelected = selectedSeats.contains(seat);

                  return GestureDetector(
                    onTap: () {
                      toggleSeat(seat);
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),

                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.white,

                        borderRadius: BorderRadius.circular(12),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          seat,

                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),

              child: SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: selectedSeats.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PassengerScreen(
                                vehicleName: widget.busName,
                                from: widget.from,
                                to: widget.to,
                                seat: selectedSeats.join(", "),
                                type: "Bus",
                              ),
                            ),
                          );
                        },

                  child: const Text("Continue", style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
