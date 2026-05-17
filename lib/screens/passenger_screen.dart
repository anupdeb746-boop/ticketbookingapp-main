import 'package:flutter/material.dart';
import 'ticket_screen.dart';

import 'ticket_model.dart';
import 'global_ticket_store.dart';

class PassengerScreen extends StatefulWidget {
  final String vehicleName;
  final String from;
  final String to;
  final String seat;
  final String type;

  const PassengerScreen({
    super.key,
    required this.vehicleName,
    required this.from,
    required this.to,
    required this.seat,
    required this.type,
  });

  @override
  State<PassengerScreen> createState() => _PassengerScreenState();
}

class _PassengerScreenState extends State<PassengerScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.type} Passenger"),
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

        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Card(
                elevation: 15,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      const Icon(Icons.person, size: 80, color: Colors.orange),

                      const SizedBox(height: 10),

                      Text(
                        "${widget.type} Passenger Details",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // NAME FIELD
                      TextField(
                        controller: nameController,

                        decoration: InputDecoration(
                          labelText: "Full Name",
                          prefixIcon: const Icon(Icons.person),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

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

                      // INFO BOX
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text("${widget.type}: ${widget.vehicleName}"),

                            Text("Route: ${widget.from} → ${widget.to}"),

                            Text("Seat: ${widget.seat}"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurpleAccent,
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

                            // SAVE TICKET
                            final ticket = TicketModel(
                              id: DateTime.now().millisecondsSinceEpoch
                                  .toString(),

                              type: widget.type,
                              name: nameController.text,
                              from: widget.from,
                              to: widget.to,
                              seat: widget.seat,
                            );

                            // ADD TO GLOBAL LIST
                            myTickets.add(ticket);

                            // GO TO TICKET SCREEN
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TicketScreen(
                                  busName: widget.vehicleName,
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
