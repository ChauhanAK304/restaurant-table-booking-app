import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(title: const Text("My Bookings",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: uid)
            .snapshots(),
        builder: (context, snapshot) {

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "No bookings found",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d = docs[i];

              return Card(

                margin: const EdgeInsets.symmetric(
                    horizontal: 15, vertical: 15),
                child: ListTile(
                  leading: const Icon(Icons.table_restaurant,size: 30,),
                  title: Text("Table ${d['tableNo']}",style: const TextStyle(fontSize: 20),),
                  subtitle: Text(
                    "${d['slot']} | Guests: ${d['guests']}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}