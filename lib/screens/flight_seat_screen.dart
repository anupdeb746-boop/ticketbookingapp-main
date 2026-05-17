import 'package:flutter/material.dart';
import 'flight_passenger_screen.dart';

class FlightSeatScreen extends StatefulWidget {
  final String flightName;
  final String from;
  final String to;

  const FlightSeatScreen({
    super.key,
    required this.flightName,
    required this.from,
    required this.to,
  });

  @override
  State<FlightSeatScreen> createState() => _FlightSeatScreenState();
}

class _FlightSeatScreenState extends State<FlightSeatScreen> {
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
        title: Text(widget.flightName),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff2193b0), Color(0xff6dd5ed)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.airline_seat_recline_normal,
              size: 60,
              color: Colors.white,
            ),

            const SizedBox(height: 10),

            const Text(
              "Select Flight Seats",
              style: TextStyle(
                fontSize: 24,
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

            // SEAT GRID
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: 24,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),

                itemBuilder: (context, index) {
                  String seat = "F${index + 1}";
                  bool isSelected = selectedSeats.contains(seat);

                  return GestureDetector(
                    onTap: () {
                      toggleSeat(seat);
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),

                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.white,

                        borderRadius: BorderRadius.circular(15),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            Icons.event_seat,
                            color: isSelected ? Colors.white : Colors.blue,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            seat,

                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // CONTINUE BUTTON
            Padding(
              padding: const EdgeInsets.all(15),

              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,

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
                              builder: (_) => FlightPassengerScreen(
                                flightName: widget.flightName,
                                from: widget.from,
                                to: widget.to,
                                seat: selectedSeats.join(", "),
                              ),
                            ),
                          );
                        },

                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
