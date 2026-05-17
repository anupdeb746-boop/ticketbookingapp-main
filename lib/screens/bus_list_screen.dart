import 'package:flutter/material.dart';
import 'bus_seat_screen.dart';

class BusListScreen extends StatelessWidget {
  final String from;
  final String to;

  const BusListScreen({super.key, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    List buses = [
      {"name": "Green Line", "time": "08:00 AM"},
      {"name": "Hanif", "time": "10:30 AM"},
      {"name": "Ena Transport", "time": "02:00 PM"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Bus"),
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

        child: ListView.builder(
          itemCount: buses.length,

          itemBuilder: (context, index) {
            final bus = buses[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),

              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: ListTile(
                contentPadding: const EdgeInsets.all(15),

                leading: const Icon(
                  Icons.directions_bus,
                  size: 40,
                  color: Colors.orange,
                ),

                title: Text(
                  bus["name"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),

                    Text("$from → $to"),

                    const SizedBox(height: 5),

                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          "Departure: ${bus["time"]}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                trailing: const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BusSeatScreen(
                        busName: bus["name"],
                        from: from,
                        to: to,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
