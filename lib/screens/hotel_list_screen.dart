import 'package:flutter/material.dart';
import 'hotel_room_screen.dart';

class HotelListScreen extends StatelessWidget {
  final String location;

  const HotelListScreen({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    List hotels = ["Grand Sultan Hotel", "Radisson Blu", "Noorjahan Grand"];

    List prices = ["৳8,500 / Night", "৳12,000 / Night", "৳6,500 / Night"];

    List ratings = ["4.8", "4.6", "4.5"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Hotels"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff8E2DE2), Color(0xff4A00E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            // LOCATION CARD
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [
                  const Icon(Icons.location_on, color: Colors.white, size: 40),

                  const SizedBox(height: 10),

                  Text(
                    location,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // HOTEL LIST
            Expanded(
              child: ListView.builder(
                itemCount: hotels.length,

                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),

                    child: Card(
                      elevation: 10,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(15),

                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),

                                  decoration: BoxDecoration(
                                    color: Colors.purple.shade100,
                                    borderRadius: BorderRadius.circular(15),
                                  ),

                                  child: const Icon(
                                    Icons.hotel,
                                    color: Colors.purple,
                                    size: 35,
                                  ),
                                ),

                                const SizedBox(width: 15),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      Text(
                                        hotels[index],

                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        "Location: $location",

                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      ratings[index],

                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),

                                Text(
                                  prices[index],

                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            SizedBox(
                              width: double.infinity,
                              height: 45,

                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.purple,
                                  foregroundColor: Colors.white,

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),

                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => HotelRoomScreen(
                                        hotelName: hotels[index],
                                        location: location,
                                      ),
                                    ),
                                  );
                                },

                                child: const Text(
                                  "Select Hotel",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
