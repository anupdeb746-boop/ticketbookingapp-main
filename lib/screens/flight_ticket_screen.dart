import 'package:flutter/material.dart';
import 'my_tickets_screen.dart';

class FlightTicketScreen extends StatelessWidget {
  final String flightName;
  final String from;
  final String to;
  final String seat;
  final String name;
  final String passport;

  const FlightTicketScreen({
    super.key,
    required this.flightName,
    required this.from,
    required this.to,
    required this.seat,
    required this.name,
    required this.passport,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flight Ticket"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.blue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Card(
              elevation: 15,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    const Icon(
                      Icons.flight_takeoff,
                      size: 90,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Flight E-Ticket",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // PASSENGER INFO
                    ticketRow("Passenger", name),

                    ticketRow("Passport", passport),

                    const Divider(height: 30),

                    // FLIGHT INFO
                    ticketRow("Flight", flightName),

                    ticketRow("Route", "$from → $to"),

                    ticketRow("Seat", seat),

                    const SizedBox(height: 25),

                    // SUCCESS BOX
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Column(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 40,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "Flight Ticket Confirmed ✈️",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.green,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Have a Safe Flight",
                            style: TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // VIEW MY TICKETS BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MyTicketsScreen(),
                            ),
                          );
                        },

                        icon: const Icon(Icons.confirmation_number),

                        label: const Text(
                          "View My Tickets",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // BACK TO HOME BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue,

                          side: const BorderSide(color: Colors.blue, width: 2),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        onPressed: () {
                          Navigator.popUntil(context, (route) => route.isFirst);
                        },

                        icon: const Icon(Icons.home),

                        label: const Text(
                          "Back To Home",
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
    );
  }

  Widget ticketRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,

              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
