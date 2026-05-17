import 'package:flutter/material.dart';

import 'bus_screen.dart';
import 'train_screen.dart';
import 'flight_screen.dart';
import 'hotel_screen.dart';
//import 'my_tickets_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("What Ticket do you need?"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,

          children: [
            ticketCard(
              context,
              Icons.directions_bus,
              "Bus Ticket",
              Colors.orange,
              const BusScreen(),
            ),

            ticketCard(
              context,
              Icons.train,
              "Train Ticket",
              Colors.green,
              const TrainScreen(),
            ),

            ticketCard(
              context,
              Icons.flight,
              "Flight Ticket",
              Colors.blue,
              const FlightScreen(),
            ),

            ticketCard(
              context,
              Icons.hotel,
              "Hotel Booking",
              Colors.purple,
              const HotelScreen(),
            ),

            // 🔥 NEW ADD: MY TICKETS
            // ticketCard(
            //   context,
            //   Icons.confirmation_number,
            //   "My Tickets",
            //   Colors.red,
            //   const MyTicketsScreen(),
            // ),
          ],
        ),
      ),
    );
  }

  Widget ticketCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget page,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),

      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },

      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, size: 60, color: Colors.white),

            const SizedBox(height: 15),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
