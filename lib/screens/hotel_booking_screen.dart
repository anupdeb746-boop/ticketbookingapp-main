import 'package:flutter/material.dart';
import 'hotel_confirm_screen.dart';

class HotelBookingScreen extends StatefulWidget {
  final String hotelName;
  final String location;
  final String roomType;

  const HotelBookingScreen({
    super.key,
    required this.hotelName,
    required this.location,
    required this.roomType,
  });

  @override
  State<HotelBookingScreen> createState() => _HotelBookingScreenState();
}

class _HotelBookingScreenState extends State<HotelBookingScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final daysController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Details"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],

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
                      const Icon(Icons.hotel, size: 80, color: Colors.purple),

                      const SizedBox(height: 10),

                      const Text(
                        "Hotel Booking",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // HOTEL INFO
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Hotel: ${widget.hotelName}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Location: ${widget.location}",
                              style: const TextStyle(fontSize: 15),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Room Type: ${widget.roomType}",
                              style: const TextStyle(fontSize: 15),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // NAME FIELD
                      TextField(
                        controller: nameController,

                        decoration: InputDecoration(
                          labelText: "Customer Name",

                          prefixIcon: const Icon(Icons.person),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // PHONE FIELD
                      TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,

                        decoration: InputDecoration(
                          labelText: "Phone Number",

                          prefixIcon: const Icon(Icons.phone),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // DAYS FIELD
                      TextField(
                        controller: daysController,
                        keyboardType: TextInputType.number,

                        decoration: InputDecoration(
                          labelText: "Number of Days",

                          prefixIcon: const Icon(Icons.calendar_today),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                            elevation: 8,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),

                          onPressed: () {
                            if (nameController.text.isEmpty ||
                                phoneController.text.isEmpty ||
                                daysController.text.isEmpty) {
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
                                builder: (_) => HotelConfirmScreen(
                                  hotelName: widget.hotelName,
                                  location: widget.location,
                                  roomType: widget.roomType,
                                  name: nameController.text,
                                  phone: phoneController.text,
                                  days: daysController.text,
                                ),
                              ),
                            );
                          },

                          child: const Text(
                            "Confirm Booking",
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
}
