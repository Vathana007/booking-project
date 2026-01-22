import 'package:flutter/material.dart';
import '../../data/services/auth_storage_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/trip_type_toggle/trip_type_toggle.dart';
import '../../core/widgets/input_tile/input_tile.dart';
import '../../core/widgets/search_button/search_button.dart';
import '../../core/widgets/price_card/price_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthStorageService _authStorage = AuthStorageService();
  Map<String, dynamic>? _userData;

  bool isOneWay = true;

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  DateTime? selectedDate;
  DateTime? returnDate;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await _authStorage.getUserData();
    setState(() {
      _userData = data;
    });
  }

  Future<void> _logout() async {
    await _authStorage.logout();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Custom Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo and subtitle
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/logo.png', // Use your logo asset here
                            height: 32,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Find cheap bus tickets',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Profile image
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      _userData?['profile_image'] ??
                          'assets/logo.png',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              /// Greeting
              Text(
                _userData != null
                    ? 'Hello, ${_userData!['full_name']} 👋'
                    : 'Welcome 👋',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 20),

              /// Search Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    /// Trip type
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.bgColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.textGrey.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isOneWay = true;
                                  returnDate = null;
                                });
                              },
                              child: TripTypeToggle(
                                title: 'One-way',
                                selected: isOneWay,
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isOneWay = false),
                              child: TripTypeToggle(
                                title: 'Round trip',
                                selected: !isOneWay,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // From input
                    TextField(
                      controller: fromController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.location_on_outlined),
                        hintText: 'From',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // To input
                    TextField(
                      controller: toController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.flag_outlined),
                        hintText: 'To',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Departure date picker
                    GestureDetector(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate ?? DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) setState(() => selectedDate = picked);
                      },
                      child: InputTile(
                        icon: Icons.calendar_month_outlined,
                        title: selectedDate != null
                          ? 'Depart: ${DateFormatter.formatDate(selectedDate!)}'
                          : 'Select departure date',
                        trailing: !isOneWay
                            ? const Icon(Icons.arrow_forward_rounded, color: AppColors.primaryBlue)
                            : null,
                      ),
                    ),

                    // Return date picker for round trip
                    if (!isOneWay)
                      GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: returnDate ?? (selectedDate ?? DateTime.now()).add(const Duration(days: 1)),
                            firstDate: selectedDate ?? DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (picked != null) setState(() => returnDate = picked);
                        },
                        child: InputTile(
                          icon: Icons.calendar_month_outlined,
                          title: returnDate != null
                            ? 'Return: ${DateFormatter.formatDate(returnDate!)}'
                            : 'Select return date',
                        ),
                      ),

                    const SizedBox(height: 20),

                    SearchButton(
                      onPressed: () {
                        if (fromController.text.isEmpty ||
                            toController.text.isEmpty ||
                            selectedDate == null ||
                            (!isOneWay && returnDate == null)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all fields'),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }
                        Navigator.pushNamed(
                          context,
                          '/bus_search_results',
                          arguments: {
                            'from': fromController.text,
                            'to': toController.text,
                            'date': selectedDate!,
                            if (!isOneWay) 'returnDate': returnDate,
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Cheap tickets
              // const Text(
              //   'Cheap bus tickets',
              //   style: TextStyle(
              //     fontSize: 18,
              //     fontWeight: FontWeight.bold,
              //     color: AppColors.textDark,
              //   ),
              // ),
              // const SizedBox(height: 8),

              const PriceCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textGrey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            label: 'Tickets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}