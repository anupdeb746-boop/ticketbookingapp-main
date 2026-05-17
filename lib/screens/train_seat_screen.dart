import 'package:flutter/material.dart';
import 'train_passenger_screen.dart';

class TrainSeatScreen extends StatefulWidget {
  final String trainName;
  final String from;
  final String to;

  const TrainSeatScreen({
    super.key,
    required this.trainName,
    required this.from,
    required this.to,
  });

  @override
  State<TrainSeatScreen> createState() => _TrainSeatScreenState();
}

class _TrainSeatScreenState extends State<TrainSeatScreen> {
  List<String> selectedSeats = [];

  void toggleSeat(String seat) {
    setState(() {
      if (selectedSeats.contains(seat)) {
        selectedSeats.remove(seat);
      } else {
        selectedSeats.add(seat);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trainName),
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
            const SizedBox(height: 20),

            const Text(
              "Select Train Seats",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Selected: ${selectedSeats.join(", ")}",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),

            const SizedBox(height: 20),

            // TRAIN INFO CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        widget.trainName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text("${widget.from} → ${widget.to}"),
                    ],
                  ),

                  const Icon(Icons.train, color: Colors.green, size: 40),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SEAT GRID
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: 24,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),

                itemBuilder: (context, index) {
                  String seat = "T${index + 1}";
                  bool isSelected = selectedSeats.contains(seat);

                  return GestureDetector(
                    onTap: () {
                      toggleSeat(seat);
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),

                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.white,

                        borderRadius: BorderRadius.circular(15),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          seat,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // CONTINUE BUTTON
            Padding(
              padding: const EdgeInsets.all(15),

              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: selectedSeats.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TrainPassengerScreen(
                                trainName: widget.trainName,
                                from: widget.from,
                                to: widget.to,
                                seat: selectedSeats.join(", "),
                              ),
                            ),
                          );
                        },

                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
