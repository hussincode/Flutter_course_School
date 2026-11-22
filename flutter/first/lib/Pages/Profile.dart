import 'dart:math';

import 'package:first/Componants/CardCustem.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final List contacts = const [
    {"name": "Item1", "Subtitle": "item1"},
    {"name": "Item1", "Subtitle": "item1"},
    {"name": "Item1", "Subtitle": "item1"},
    {"name": "Item1", "Subtitle": "item1"},
    {"name": "Item1", "Subtitle": "item1"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(top: 5),
          child: Center(
            child: Text(
              "Dashboard",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
        leading: const Icon(Icons.menu, color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications_outlined),
          )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(4, 5, 4, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(11, 20, 0, 10),
              child: Text(
                "List of Account",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20),
              ),
            ),
            const SizedBox(height: 10),
            
            // 3 Stat Cards wrapped in Expanded / Flexible to prevent horizontal overflow
            Row(
              children: [
                Expanded(
                  child: _buildStatCard("Bank amount", "\$2500.00", Colors.purple),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard("Credit Card", "\$2500.00", Colors.orange),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard("Cash", "\$2500.00", Colors.green),
                ),
              ],
            ),
            
            // Total Balance Card
            Container(
              margin: const EdgeInsets.fromLTRB(10, 25, 10, 0),
              padding: const EdgeInsets.only(top: 17),
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(color: Colors.grey, spreadRadius: 0.5, offset: Offset(0, 5), blurRadius: 13)
                ],
                borderRadius: const BorderRadius.all(Radius.circular(15)),
                color: Colors.white,
              ),
              child: const Column(
                children: [
                  Text("\$4800.00", style: TextStyle(color: Colors.orange, fontSize: 36, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Total Balance", style: TextStyle(color: Colors.black45, fontSize: 18, fontWeight: FontWeight.bold))
                ],
              ),
            ),
            
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.fromLTRB(11, 15, 0, 10),
              child: Text(
                "Last Records Overview",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20),
              ),
            ),
            
            // FIXED: Wrapped ListView.builder in Expanded so it doesn't crash the Column
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  
                  return Cardcustem(
                    name: contact['name']!,       // FIXED: Use map bracket notation
                    Subtitle: contact['Subtitle']!, // FIXED: Use map bracket notation
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: color),
        color: color,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        boxShadow: const [
          BoxShadow(color: Colors.grey, spreadRadius: 2, offset: Offset(0, 5), blurRadius: 10)
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}