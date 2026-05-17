import 'package:flutter/material.dart';
import 'hotel_booking_screen.dart';

class HotelRoomScreen extends StatefulWidget {
  final String hotelName;
  final String location;

  const HotelRoomScreen({
    super.key,
    required this.hotelName,
    required this.location,
  });

  @override
  State<HotelRoomScreen> createState() => _HotelRoomScreenState();
}

class _HotelRoomScreenState extends State<HotelRoomScreen> {
  String selectedRoom = "";

  final List<Map<String, dynamic>> rooms = [
    {
      "name": "Standard",
      "price": "৳3,000 / Night",
      "icon": Icons.hotel,
      "color": Colors.blue,
    },
    {
      "name": "Deluxe",
      "price": "৳5,000 / Night",
      "icon": Icons.king_bed,
      "color": Colors.orange,
    },
    {
      "name": "Suite",
      "price": "৳8,000 / Night",
      "icon": Icons.apartment,
      "color": Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.hotelName),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.deepPurpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(15),
              ),

              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.white),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      widget.location,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Select Your Room",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: rooms.length,

                itemBuilder: (context, index) {
                  final room = rooms[index];
                  bool isSelected = selectedRoom == room["name"];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRoom = room["name"];
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),

                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),

                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: isSelected ? room["color"] : Colors.white,

                        borderRadius: BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: isSelected
                                ? Colors.white
                                : room["color"],

                            child: Icon(
                              room["icon"],
                              color: isSelected ? room["color"] : Colors.white,
                              size: 30,
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  room["name"],
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  room["price"],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: isSelected
                                        ? Colors.white70
                                        : Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,

                            color: isSelected ? Colors.white : Colors.grey,

                            size: 30,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.purple,
                    elevation: 10,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: selectedRoom.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HotelBookingScreen(
                                hotelName: widget.hotelName,
                                location: widget.location,
                                roomType: selectedRoom,
                              ),
                            ),
                          );
                        },

                  child: const Text(
                    "Continue Booking",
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
