import 'package:flutter/material.dart';
import 'flight_ticket_screen.dart';

class FlightPassengerScreen extends StatefulWidget {
  final String flightName;
  final String from;
  final String to;
  final String seat;

  const FlightPassengerScreen({
    super.key,
    required this.flightName,
    required this.from,
    required this.to,
    required this.seat,
  });

  @override
  State<FlightPassengerScreen> createState() => _FlightPassengerScreenState();
}

class _FlightPassengerScreenState extends State<FlightPassengerScreen> {
  final nameController = TextEditingController();
  final passportController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Passenger Info"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.blue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Card(
                elevation: 15,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      const Icon(Icons.flight, size: 80, color: Colors.blue),

                      const SizedBox(height: 10),

                      const Text(
                        "Flight Passenger Details",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // NAME FIELD
                      TextField(
                        controller: nameController,

                        decoration: InputDecoration(
                          labelText: "Passenger Name",
                          prefixIcon: const Icon(Icons.person),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // PASSPORT FIELD
                      TextField(
                        controller: passportController,

                        decoration: InputDecoration(
                          labelText: "Passport Number",
                          prefixIcon: const Icon(Icons.badge),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // FLIGHT INFO BOX
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Flight: ${widget.flightName}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text("Route: ${widget.from} → ${widget.to}"),

                            const SizedBox(height: 5),

                            Text("Seat: ${widget.seat}"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),

                          onPressed: () {
                            if (nameController.text.isEmpty ||
                                passportController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please fill all fields"),
                                ),
                              );

                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FlightTicketScreen(
                                  flightName: widget.flightName,
                                  from: widget.from,
                                  to: widget.to,
                                  seat: widget.seat,
                                  name: nameController.text,
                                  passport: passportController.text,
                                ),
                              ),
                            );
                          },

                          child: const Text(
                            "Generate Ticket",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
