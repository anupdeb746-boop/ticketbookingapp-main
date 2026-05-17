import 'package:flutter/material.dart';
import 'train_seat_screen.dart';

class TrainListScreen extends StatelessWidget {
  final String from;
  final String to;

  const TrainListScreen({super.key, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    List trains = [
      "Subarna Express",
      "Parabat Express",
      "Joyantika Express",
      "Upaban Express",
    ];

    List trainTimes = ["07:30 AM", "10:15 AM", "02:45 PM", "09:00 PM"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Trains"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.teal],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            // ROUTE CARD
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.route, color: Colors.green),

                      SizedBox(width: 8),

                      Text(
                        "Selected Route",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "$from  →  $to",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // TRAIN LIST
            Expanded(
              child: ListView.builder(
                itemCount: trains.length,

                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),

                    child: Card(
                      elevation: 8,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(10),

                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.green.shade100,

                            child: const Icon(
                              Icons.train,
                              color: Colors.green,
                              size: 30,
                            ),
                          ),

                          title: Text(
                            trains[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),

                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 8),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "Departure: ${trainTimes[index]}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text("$from  →  $to"),
                              ],
                            ),
                          ),

                          trailing: Container(
                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TrainSeatScreen(
                                  trainName: trains[index],
                                  from: from,
                                  to: to,
                                ),
                              ),
                            );
                          },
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
