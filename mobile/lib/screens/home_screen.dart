import 'package:flutter/material.dart';

import '../utils/constants.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/status_chip.dart';
import '../widgets/custom_button.dart';
import 'health_screen.dart';
import 'tracking_screen.dart';
import 'booking_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_currentTab == 0) {
      body = _buildHomeTab(context);
    } else if (_currentTab == 1) {
      body = _buildBookingsTab();
    } else if (_currentTab == 2) {
      body = _buildProfileTab();
    } else {
      body = _buildSosTab();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Drive Saathi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: (index) {
          setState(() => _currentTab = index);
        },
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shield),
            label: 'SOS',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // TODO: re‑add vehicles.fetchVehicles() and bookings.fetchBookings() when providers are ready
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Logo + quote
          Row(
            children: const [
              Icon(
                Icons.directions_car_filled,
                size: 32,
                color: Color(0xFFFFC107),
              ),
              SizedBox(width: 8),
              Text(
                'Drive Saathi',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            '"Your companion for safer rides and smarter service."',
            style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 16),

          Text('Welcome back, driver!', style: AppTextStyles.heading1),
          const SizedBox(height: 8),
          Text(
            'Your vehicles, bookings and health status in one place.',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 16),

          // Quick actions row (including SOS)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _QuickAction(
                icon: Icons.add_circle_outline,
                label: 'New booking',
                onTap: () {
                  Navigator.pushNamed(context, BookingScreen.routeName);
                },
              ),
              _QuickAction(
                icon: Icons.monitor_heart_outlined,
                label: 'Health',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    HealthScreen.routeName,
                    arguments: 1, // sample vehicleId
                  );
                },
              ),
              _QuickAction(
                icon: Icons.location_searching,
                label: 'Tracking',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    TrackingScreen.routeName,
                    arguments: 1, // sample bookingId
                  );
                },
              ),
              _QuickAction(
                icon: Icons.shield,
                label: 'SOS',
                onTap: () {
                  _showSosBottomSheet(context);
                },
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Active booking (placeholder)
          Text('Active booking', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('No active bookings right now.'),
          ),

          const SizedBox(height: 16),

          // Upcoming service card (placeholder)
          _buildUpcomingServiceCard(),

          const SizedBox(height: 24),

          // Vehicles section (placeholder)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Your vehicles', style: AppTextStyles.heading2),
              TextButton(
                onPressed: () {
                  // TODO: navigate to full vehicle list
                },
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('No vehicles added yet.'),

          const SizedBox(height: 24),

          // Book service button
          CustomButton(
            text: 'Add my vehicle',
            onPressed: () {
              // TODO: navigate to AddVehicleScreen
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingServiceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: const [
          Icon(
            Icons.event_available,
            color: Color(0xFFFFA000),
            size: 32,
          ),
          SizedBox(width: 12),
          Expanded(
            child: _UpcomingServiceText(),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsTab() {
    return const Center(
      child: Text('No bookings yet. Pull down on Home to refresh.'),
    );
  }

  Widget _buildProfileTab() {
    return const Center(
      child: Text('Profile coming soon'),
    );
  }

  Widget _buildSosTab() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shield,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 12),
            const Text(
              'Emergency SOS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'In case of breakdown or accident, you can quickly call '
              'the helpline or share your live location.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Call SOS helpline',
                onPressed: () {
                  // TODO: emergency call
                },
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Share live location',
                isPrimary: false,
                onPressed: () {
                  // TODO: share location
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSosBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: const [
                  Icon(Icons.shield, color: Colors.red),
                  SizedBox(width: 8),
                  Text(
                    'Emergency SOS',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Use SOS only in case of breakdown or emergency on road.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: 'Call SOS helpline',
                  onPressed: () {
                    // TODO: place emergency call or hit SOS API
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: 'Share live location',
                  isPrimary: false,
                  onPressed: () {
                    // TODO: share location with contact / service
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _UpcomingServiceText extends StatelessWidget {
  const _UpcomingServiceText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'My upcoming service',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'No upcoming service booked.',
          style: TextStyle(fontSize: 13),
        ),
        SizedBox(height: 4),
        Text(
          'Tap "Book service now" to schedule.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryDark),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.body.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
