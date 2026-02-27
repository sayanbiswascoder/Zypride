import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/primary_button.dart';

class DriverDashboardScreen extends StatefulWidget {
  const DriverDashboardScreen({super.key});

  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _priceController = TextEditingController(text: '220');

  DateTime? _rideDate;
  TimeOfDay? _rideTime;
  int _availableSeats = 2;
  bool _ridePublished = false;
  bool _autoAccept = false;

  final List<_RideRequest> _requests = [
    _RideRequest(
      name: 'Ananya Sen',
      rating: 4.9,
      pickupPoint: 'City Center Metro',
      dropPoint: 'Tech Park Gate 2',
      seatsRequested: 1,
      offeredAmountInr: '140',
    ),
    _RideRequest(
      name: 'Rahul Mehta',
      rating: 4.7,
      pickupPoint: 'West End Signal',
      dropPoint: 'Green Valley',
      seatsRequested: 2,
      offeredAmountInr: '260',
    ),
  ];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Ride'),
        actions: [
          Row(
            children: [
              Text(
                'Auto-accept',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
              Switch(
                value: _autoAccept,
                onChanged: (value) {
                  setState(() {
                    _autoAccept = value;
                  });
                },
              ),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPublishCard(context),
            const SizedBox(height: 14),
            if (_ridePublished) _buildActiveRideCard(context),
            if (_ridePublished) const SizedBox(height: 18),
            Text(
              'Matched Requests',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _ridePublished
                  ? 'Passengers requesting seats on your route.'
                  : 'Publish a ride first to receive matching requests.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            if (_requests.isEmpty)
              _buildEmptyState(context)
            else
              ..._requests.map(
                (request) => _buildRequestCard(context, request),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPublishCard(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Publish Your Route',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'If you are already traveling from A to B, list your free seats.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _fromController,
              decoration: const InputDecoration(
                labelText: 'From',
                hintText: 'Pickup area (A)',
                prefixIcon: Icon(Icons.trip_origin),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _toController,
              decoration: const InputDecoration(
                labelText: 'To',
                hintText: 'Destination area (B)',
                prefixIcon: Icon(Icons.flag_outlined),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickRideDate,
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      _rideDate == null
                          ? 'Date'
                          : '${_rideDate!.day}/${_rideDate!.month}/${_rideDate!.year}',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickRideTime,
                    icon: const Icon(Icons.access_time, size: 18),
                    label: Text(
                      _rideTime == null ? 'Time' : _rideTime!.format(context),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _priceController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Price / seat (INR)',
                      hintText: '220',
                      prefixIcon: Icon(Icons.currency_rupee),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    initialValue: _availableSeats,
                    decoration: const InputDecoration(
                      labelText: 'Free seats',
                      prefixIcon: Icon(Icons.event_seat_outlined),
                    ),
                    items: const [1, 2, 3, 4]
                        .map(
                          (seats) => DropdownMenuItem(
                            value: seats,
                            child: Text('$seats seat${seats > 1 ? 's' : ''}'),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _availableSeats = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              text: _ridePublished ? 'Update Ride Listing' : 'Publish Ride',
              onPressed: _publishRide,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveRideCard(BuildContext context) {
    final theme = Theme.of(context);
    final routeText =
        '${_fromController.text.trim()} -> ${_toController.text.trim()}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevatedColor.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.greenAccent),
              const SizedBox(width: 8),
              Text(
                'Ride listed and visible',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(routeText, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 6),
          Text(
            'Seats: $_availableSeats | Price: ${_priceController.text.trim()} INR/seat',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildRequestCard(BuildContext context, _RideRequest request) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primary.withValues(
                    alpha: 0.2,
                  ),
                  child: Text(
                    request.name.characters.first,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Rating ${request.rating} | ${request.seatsRequested} seat(s)',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'INR ${request.offeredAmountInr}',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _routeRow(
              icon: Icons.trip_origin,
              iconColor: Colors.amberAccent,
              label: 'Pickup',
              value: request.pickupPoint,
            ),
            const SizedBox(height: 8),
            _routeRow(
              icon: Icons.flag_outlined,
              iconColor: theme.colorScheme.secondary,
              label: 'Drop',
              value: request.dropPoint,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _handleRequest(request, accepted: false),
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PrimaryButton(
                    text: 'Accept',
                    onPressed: () => _handleRequest(request, accepted: true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _routeRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        Expanded(child: Text(value)),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevatedColor.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.notifications_none_outlined,
            size: 38,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 8),
          Text(
            'No requests yet',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'When passengers pick your route, requests will appear here.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Future<void> _pickRideDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _rideDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 180)),
    );

    if (selected == null) return;
    setState(() {
      _rideDate = selected;
    });
  }

  Future<void> _pickRideTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _rideTime ?? TimeOfDay.now(),
    );

    if (selected == null) return;
    setState(() {
      _rideTime = selected;
    });
  }

  void _publishRide() {
    if (_fromController.text.trim().isEmpty ||
        _toController.text.trim().isEmpty ||
        _rideDate == null ||
        _rideTime == null ||
        _priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fill route, date, time and price.')),
      );
      return;
    }

    setState(() {
      _ridePublished = true;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Ride listing is live now.')));
  }

  void _handleRequest(_RideRequest request, {required bool accepted}) {
    setState(() {
      _requests.remove(request);
    });

    final message = accepted
        ? 'Request accepted. Passenger notified.'
        : 'Request rejected.';

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _RideRequest {
  const _RideRequest({
    required this.name,
    required this.rating,
    required this.pickupPoint,
    required this.dropPoint,
    required this.seatsRequested,
    required this.offeredAmountInr,
  });

  final String name;
  final double rating;
  final String pickupPoint;
  final String dropPoint;
  final int seatsRequested;
  final String offeredAmountInr;
}
