import 'package:flutter/material.dart';
import 'my_tickets_screen.dart';

class HotelConfirmScreen extends StatelessWidget {
  final String hotelName;
  final String location;
  final String roomType;
  final String name;
  final String phone;
  final String days;

  const HotelConfirmScreen({
    super.key,
    required this.hotelName,
    required this.location,
    required this.roomType,
    required this.name,
    required this.phone,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Confirmed"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.teal],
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
                  padding: const EdgeInsets.all(25),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      // SUCCESS ICON
                      Container(
                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.check_circle,
                          size: 80,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Booking Successful!",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Your hotel booking has been confirmed",
                        textAlign: TextAlign.center,

                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),

                      const SizedBox(height: 25),

                      // BOOKING INFO CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Column(
                          children: [
                            buildInfoRow(Icons.person, "Customer", name),

                            const Divider(),

                            buildInfoRow(Icons.phone, "Phone", phone),

                            const Divider(),

                            buildInfoRow(Icons.hotel, "Hotel", hotelName),

                            const Divider(),

                            buildInfoRow(
                              Icons.location_on,
                              "Location",
                              location,
                            ),

                            const Divider(),

                            buildInfoRow(Icons.bed, "Room Type", roomType),

                            const Divider(),

                            buildInfoRow(
                              Icons.calendar_today,
                              "Days",
                              "$days Days",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // VIEW TICKETS BUTTON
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
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // HOME BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),

                          onPressed: () {
                            Navigator.popUntil(
                              context,
                              (route) => route.isFirst,
                            );
                          },

                          icon: const Icon(Icons.home),

                          label: const Text(
                            "Back To Home",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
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

  Widget buildInfoRow(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Icon(icon, color: Colors.green),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 3),

              Text(value, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
