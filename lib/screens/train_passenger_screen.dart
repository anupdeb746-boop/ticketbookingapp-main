import 'package:flutter/material.dart';
import 'train_ticket_screen.dart';

class TrainPassengerScreen extends StatefulWidget {
  final String trainName;
  final String from;
  final String to;
  final String seat;

  const TrainPassengerScreen({
    super.key,
    required this.trainName,
    required this.from,
    required this.to,
    required this.seat,
  });

  @override
  State<TrainPassengerScreen> createState() => _TrainPassengerScreenState();
}

class _TrainPassengerScreenState extends State<TrainPassengerScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Passenger Info"),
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
                      // ICON
                      Container(
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.person,
                          size: 70,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "Passenger Details",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Enter train passenger information",
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),

                      const SizedBox(height: 25),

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

                      const SizedBox(height: 20),

                      // INFO CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Train: ${widget.trainName}",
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

                      const SizedBox(height: 30),

                      // BUTTON
                      SizedBox(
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

                          onPressed: () {
                            if (nameController.text.isEmpty ||
                                phoneController.text.isEmpty) {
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
                                builder: (_) => TrainTicketScreen(
                                  trainName: widget.trainName,
                                  from: widget.from,
                                  to: widget.to,
                                  seat: widget.seat,
                                  name: nameController.text,
                                  phone: phoneController.text,
                                ),
                              ),
                            );
                          },

                          child: const Text(
                            "Generate Ticket",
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
