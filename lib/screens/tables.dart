import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class TablesScreen extends StatefulWidget {
  final DateTime date;
  final String slot;
  final int guests;

  const TablesScreen({
    super.key,
    required this.date,
    required this.slot,
    required this.guests,
  });

  @override
  State<TablesScreen> createState() => _TablesScreenState();
}

class _TablesScreenState extends State<TablesScreen> {
  final firestore = FirestoreService();
  List<int> tables = [2,2,3, 4, 4, 6, 6, 8];

  List<int> bookedTables = []; // already booked tables
  int? selectedTable; // currently selected table

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(title: const Text("Select Table")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: tables.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  bool isBooked = bookedTables.contains(index + 1);
                  bool canFit = tables[index] >= widget.guests && !isBooked;
                  bool isSelected = selectedTable == index;

                  Color tableColor;
                  if (isBooked) {
                    tableColor = Colors.red;
                  } else if (canFit) {
                    tableColor = Colors.green;
                  } else {
                    tableColor = Colors.grey;
                  }

                  return InkWell(
                    onTap: canFit
                        ? () => setState(() => selectedTable = index)
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: tableColor,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected
                            ? Border.all(color: Colors.orange, width: 3)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(2, 2),
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          "Table ${index + 1}\n${tables[index]} Seats",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 18),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            /// Confirm Booking Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: selectedTable != null
                    ? () async {
                  int tableNo = selectedTable! + 1;

                  await firestore.bookTable(
                    tableNo: tableNo,
                    date: widget.date,
                    slot: widget.slot,
                    guests: widget.guests,
                  );

                  setState(() {
                    bookedTables.add(tableNo);
                    selectedTable = null; // reset selection
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          "Table $tableNo booked for ${tables[tableNo - 1]} seats",
                          style: const TextStyle(fontSize: 18)),
                    ),
                  );
                }
                    : null,
                child: const Text(
                  "Confirm Booking",
                  style: TextStyle(fontSize: 20,color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}