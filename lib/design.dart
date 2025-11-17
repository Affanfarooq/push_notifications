import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


// Model for shop data to keep the code clean
class Shop {
  final String name;
  final String imageUrl;
  final double rating;
  final String distance;
  final String price1;
  final String price2;
  final bool isCertified;

  Shop({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.distance,
    required this.price1,
    required this.price2,
    this.isCertified = false,
  });
}

// Main screen that holds the Bottom Navigation Bar and pages
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // List of pages to be displayed
  static final List<Widget> _widgetOptions = <Widget>[
    const HomeScreen(),
    const Center(child: Text('Shop Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Deliveries Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Payments Page', style: TextStyle(fontSize: 24))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping_outlined),
            activeIcon: Icon(Icons.local_shipping),
            label: 'Deliveries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet),
            label: 'Payments',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF007AFF), // iOS Blue color
        unselectedItemColor: Colors.grey[600],
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        elevation: 8.0,
      ),
    );
  }
}

// The actual Home Screen content from the design
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Mock data for the shops
  static final List<Shop> shops = [
    Shop(
      name: 'Aqua Hydrant',
      imageUrl: 'https://i.imgur.com/2z21s23.png',
      rating: 4.8,
      distance: '2.5km',
      price1: 'Rs. 80',
      price2: 'Rs. 50',
    ),
    Shop(
      name: 'Roplant.pk',
      imageUrl: 'https://i.imgur.com/eY2a7gJ.png',
      rating: 4.8,
      distance: '2.5km',
      price1: 'Rs. 80',
      price2: 'Rs. 50',
      isCertified: true,
    ),
    Shop(
      name: 'Hydro pro',
      imageUrl: 'https://i.imgur.com/GIfA2nL.png',
      rating: 4.8,
      distance: '2.5km',
      price1: 'Rs. 80',
      price2: 'Rs. 50',
    ),
    Shop(
      name: 'Water warehou...',
      imageUrl: 'https://i.imgur.com/1GfFwZg.png',
      rating: 4.8,
      distance: '2.5km',
      price1: 'Rs. 80',
      price2: 'Rs. 50',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Using a CustomScrollView for more control over scrolling elements
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            backgroundColor: Colors.white,
            pinned: false,
            floating: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: _buildTopHeader(),
                  ),
                ],
              ),
            ),
            // Height of the app bar content
            expandedHeight: 80,
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSearchBar(),
                      const SizedBox(height: 24),
                      _buildBanner(),
                      const SizedBox(height: 24),
                      const Text(
                        "Shop's Nearby You",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                _buildShopsGrid(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Muhammad Eshal',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.location_on, color: Color(0xFF8A8A8), size: 16),
                SizedBox(width: 4),
                Text(
                  'Gulshan-e-Iqbal block-2',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8D)),
                ),
              ],
            ),
          ],
        ),
        Icon(Icons.notifications_none, color: Color(0xFF007AFF), size: 30),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search Shop',
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
          prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue[300]!, width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Image.network(
        // Using a stable image link
        'https://i.imgur.com/dKsdUqE.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: 160,
      ),
    );
  }

  Widget _buildShopsGrid() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: shops.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.72, // Adjusted ratio for better visual fit
      ),
      itemBuilder: (context, index) {
        return ShopCard(shop: shops[index]);
      },
    );
  }
}

class ShopCard extends StatelessWidget {
  final Shop shop;
  const ShopCard({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15.0),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Image.network(
                    shop.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                shop.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 18),
                                const SizedBox(width: 3),
                                Text(shop.rating.toString(), style: const TextStyle(fontSize: 13, color: Colors.black54)),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.local_shipping_outlined, color: Colors.grey[600], size: 18),
                            const SizedBox(width: 6),
                            Text(shop.distance, style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.local_drink_outlined, color: Colors.grey[600], size: 18),
                            const SizedBox(width: 6),
                            Text(shop.price1, style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                            const SizedBox(width: 12),
                            // Using a more representative icon for the canister
                            Icon(Icons.opacity_outlined, color: Colors.grey[600], size: 18),
                            const SizedBox(width: 6),
                            Text(shop.price2, style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (shop.isCertified)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        'Certified',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      SizedBox(width: 3),
                      Icon(Icons.check_circle, color: Colors.white, size: 12),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}