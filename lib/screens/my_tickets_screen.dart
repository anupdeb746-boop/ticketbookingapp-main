import 'package:flutter/material.dart';
import 'global_ticket_store.dart';
import 'ticket_detail_screen.dart';
import 'edit_ticket_screen.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  void deleteTicket(String id) {
    setState(() {
      myTickets.removeWhere((t) => t.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tickets"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: myTickets.isEmpty
            ? const Center(
                child: Text(
                  "No Tickets Found",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: myTickets.length,

                itemBuilder: (context, index) {
                  final ticket = myTickets[index];

                  return Container(
                    margin: const EdgeInsets.all(10),

                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),

                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurple,
                          child: const Icon(
                            Icons.confirmation_number,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          "${ticket.type} - ${ticket.name}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),

                            Text("${ticket.from} → ${ticket.to}"),

                            const SizedBox(height: 5),

                            Text("Seat: ${ticket.seat}"),
                          ],
                        ),

                        trailing: PopupMenuButton(
                          icon: const Icon(Icons.more_vert),

                          itemBuilder: (context) => const [
                            PopupMenuItem(value: "view", child: Text("View")),
                            PopupMenuItem(value: "edit", child: Text("Edit")),
                            PopupMenuItem(
                              value: "delete",
                              child: Text("Delete"),
                            ),
                          ],

                          onSelected: (value) {
                            if (value == "delete") {
                              setState(() {
                                myTickets.removeWhere((t) => t.id == ticket.id);
                              });
                            }

                            if (value == "view") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      TicketDetailScreen(ticket: ticket),
                                ),
                              );
                            }

                            if (value == "edit") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      EditTicketScreen(ticket: ticket),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
