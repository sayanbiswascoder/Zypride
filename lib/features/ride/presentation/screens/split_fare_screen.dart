import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/theme/app_theme.dart';

class SplitFareScreen extends StatefulWidget {
  const SplitFareScreen({super.key});

  @override
  State<SplitFareScreen> createState() => _SplitFareScreenState();
}

class _SplitFareScreenState extends State<SplitFareScreen> {
  final List<String> _selectedContacts = [];
  static const double _totalFareInr = 480;

  final List<Map<String, dynamic>> _contacts = [
    {
      'name': 'Sarah Johnson',
      'phone': '+1 234 567 8900',
      'image': 'https://i.pravatar.cc/150?img=5',
    },
    {
      'name': 'Michael Chen',
      'phone': '+1 234 567 8901',
      'image': 'https://i.pravatar.cc/150?img=12',
    },
    {
      'name': 'Emily Davis',
      'phone': '+1 234 567 8902',
      'image': 'https://i.pravatar.cc/150?img=1',
    },
    {
      'name': 'James Wilson',
      'phone': '+1 234 567 8903',
      'image': 'https://i.pravatar.cc/150?img=14',
    },
    {
      'name': 'Emma Thompson',
      'phone': '+1 234 567 8904',
      'image': 'https://i.pravatar.cc/150?img=9',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Split Fare'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [TextButton(onPressed: () {}, child: const Text('Search'))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Estimated Fare',
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      'INR 480',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                if (_selectedContacts.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Your Share',
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        'INR ${(_totalFareInr / (_selectedContacts.length + 1)).toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          if (_selectedContacts.isNotEmpty) ...[
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedContacts.length,
                itemBuilder: (context, index) {
                  final contact = _contacts.firstWhere(
                    (c) => c['name'] == _selectedContacts[index],
                  );
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: NetworkImage(contact['image']),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedContacts.remove(contact['name']);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          contact['name'].split(' ')[0],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const Divider(color: Colors.white12),
          ],

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: _contacts.length,
              itemBuilder: (context, index) {
                final contact = _contacts[index];
                final isSelected = _selectedContacts.contains(contact['name']);

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(contact['image']),
                  ),
                  title: Text(
                    contact['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    contact['phone'],
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: isSelected
                      ? const Icon(
                          Icons.check_circle,
                          color: AppTheme.primaryColor,
                        )
                      : OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _selectedContacts.add(contact['name']);
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          child: const Text('Select'),
                        ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: _selectedContacts.isEmpty ? 'Skip' : 'Send Invite',
                onPressed: () {
                  // Go back to details or payment
                  context.pop();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
