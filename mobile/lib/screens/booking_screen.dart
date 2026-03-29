import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class BookingScreen extends StatefulWidget {
  static const String routeName = '/new-booking';

  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();

  String _vehicleType = 'Car';
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  String _serviceType = 'Scheduled service';
  final _problemController = TextEditingController();
  final _locationController = TextEditingController();
  DateTime? _date;
  TimeOfDay? _time;
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _problemController.dispose();
    _locationController.dispose();
    _nameController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final result = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (result != null) {
      setState(() => _date = result);
    }
  }

  Future<void> _pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (result != null) {
      setState(() => _time = result);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking created (mock)!')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _date == null
        ? 'Select date'
        : '${_date!.day.toString().padLeft(2, '0')}/'
            '${_date!.month.toString().padLeft(2, '0')}/'
            '${_date!.year}';

    final timeText = _time == null ? 'Select time' : _time!.format(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('New booking'),
      ),
      body: Container(
        color: const Color(0xFFF5F5F5),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Header
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tell us about your vehicle\nand what you need today.',
                    style: AppTextStyles.heading1.copyWith(fontSize: 20),
                  ),
                ),
                const SizedBox(height: 16),

                // Vehicle card
                _SectionCard(
                  title: 'Vehicle details',
                  icon: Icons.directions_car_filled,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select vehicle type',
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          _buildTypeChip('Car'),
                          _buildTypeChip('Bike'),
                          _buildTypeChip('Other'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _brandController,
                        decoration: const InputDecoration(
                          labelText: 'Brand',
                          hintText: 'e.g. Maruti, Hero',
                          prefixIcon: Icon(Icons.local_offer_outlined),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Brand is required'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _modelController,
                        decoration: const InputDecoration(
                          labelText: 'Model',
                          hintText: 'e.g. Swift, Splendor',
                          prefixIcon: Icon(Icons.directions_car_outlined),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Model is required'
                            : null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Service card
                _SectionCard(
                  title: 'Service details',
                  icon: Icons.build_circle_outlined,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<String>(
                        value: _serviceType,
                        decoration: const InputDecoration(
                          labelText: 'Service type',
                          prefixIcon: Icon(Icons.miscellaneous_services),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Scheduled service',
                            child: Text('Scheduled service'),
                          ),
                          DropdownMenuItem(
                            value: 'General checkup',
                            child: Text('General checkup'),
                          ),
                          DropdownMenuItem(
                            value: 'Breakdown / towing',
                            child: Text('Breakdown / towing'),
                          ),
                          DropdownMenuItem(
                            value: 'Puncture / tyre issue',
                            child: Text('Puncture / tyre issue'),
                          ),
                          DropdownMenuItem(
                            value: 'Battery issue',
                            child: Text('Battery issue'),
                          ),
                          DropdownMenuItem(
                            value: 'Accident / body repair',
                            child: Text('Accident / body repair'),
                          ),
                          DropdownMenuItem(
                            value: 'Other',
                            child: Text('Other'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _serviceType = value);
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _problemController,
                        decoration: const InputDecoration(
                          labelText: 'Problem description (optional)',
                          hintText:
                              'Describe any noise, warning lights, or issues',
                          prefixIcon: Icon(Icons.description_outlined),
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Location & time card
                _SectionCard(
                  title: 'Location & time',
                  icon: Icons.location_on_outlined,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _locationController,
                        decoration: const InputDecoration(
                          labelText: 'Pickup location / landmark',
                          prefixIcon: Icon(Icons.place_outlined),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Location is required'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _pickDate,
                              icon: const Icon(Icons.calendar_today_outlined),
                              label: Text(dateText),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _pickTime,
                              icon: const Icon(Icons.access_time_outlined),
                              label: Text(timeText),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Contact card
                _SectionCard(
                  title: 'Contact',
                  icon: Icons.person_outline,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Your name',
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Name is required'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile number',
                          prefixIcon: Icon(Icons.phone_android),
                        ),
                        validator: (v) => (v == null || v.trim().length < 10)
                            ? 'Enter valid mobile number'
                            : null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Confirm button
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: 'Confirm booking',
                    onPressed: _submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeChip(String value) {
    final bool selected = _vehicleType == value;
    return ChoiceChip(
      label: Text(value),
      selected: selected,
      selectedColor: AppColors.primary.withOpacity(0.2),
      labelStyle: TextStyle(
        color: selected ? AppColors.primaryDark : Colors.black87,
        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
      ),
      onSelected: (_) => setState(() => _vehicleType = value),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primaryDark, size: 20),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: AppTextStyles.heading2.copyWith(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
