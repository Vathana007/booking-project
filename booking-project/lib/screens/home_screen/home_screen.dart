import 'package:flutter/material.dart';
import '../../data/services/auth_storage_service.dart';
import '../../theme/app_colors.dart';
import '../../widgets/trip_type_toggle/trip_type_toggle.dart';
import '../../widgets/input_tile/input_tile.dart';
import '../../widgets/search_button/search_button.dart';
import '../../widgets/price_card/price_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthStorageService _authStorage = AuthStorageService();
  Map<String, dynamic>? _userData;

  bool isOneWay = true;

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
                          'https://randomuser.me/api/portraits/women/44.jpg',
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
                              onTap: () => setState(() => isOneWay = true),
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

                    const InputTile(
                      icon: Icons.location_on_outlined,
                      title: 'Manchester, United Kingdom',
                    ),
                    const SizedBox(height: 12),

                    const InputTile(
                      icon: Icons.flag_outlined,
                      title: 'Paris, France',
                    ),
                    const SizedBox(height: 12),

                    InputTile(
                      icon: Icons.calendar_month_outlined,
                      title: 'Sun, Nov 6',
                      trailing: isOneWay
                          ? const Text(
                              '+ Add return',
                              style: TextStyle(color: AppColors.successGreen),
                            )
                          : null,
                    ),

                    const SizedBox(height: 20),

                    SearchButton(
                      onPressed: () {
                        // TODO: Implement search logic
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Cheap tickets
              const Text(
                'Cheap bus tickets',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),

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
