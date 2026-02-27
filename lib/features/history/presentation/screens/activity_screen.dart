import 'package:flutter/material.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          final isRide = index % 2 == 0;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isRide
                      ? const Color(0xFF3B82F6).withValues(alpha: 0.1)
                      : const Color(0xFF10B981).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isRide ? Icons.directions_car : Icons.local_offer_outlined,
                  color: isRide
                      ? const Color(0xFF3B82F6)
                      : const Color(0xFF10B981),
                ),
              ),
              title: Text(
                isRide ? 'Ride to Central Park' : 'Promo Discount',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Oct ${24 - index}, 2023 - ${10 + index}:30 AM',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              trailing: Text(
                isRide ? '-INR ${150 + (index * 20)}' : '-INR 80',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isRide ? Colors.white : const Color(0xFF10B981),
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
