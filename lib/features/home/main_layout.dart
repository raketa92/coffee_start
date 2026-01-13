import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/core/widgets/bottom_navbar.dart';
import 'package:coffee_start/features/cart/presentation/pages/cart_items_list.dart';
import 'package:coffee_start/features/home/home.dart';
import 'package:coffee_start/features/products/presentation/pages/products_liked.dart';
import 'package:coffee_start/features/shops/presentation/pages/shops_list.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final List<String> _titles = ['Home', 'Shops', 'Liked Products', 'Cart'];

  List<Widget> _screens() {
    return [
      const Home(),
      const ShopsList(),
      const LikedProductsList(),
      const CartItemsList(),
    ];
  }

  final PageController _pageController = PageController();
  int _selectedIndex = 0;

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int index) {
    _pageController.jumpToPage(index);
    _onPageChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context),
      body: _buildBody(),
      // bottomNavigationBar: BottomNavBar(),
      bottomNavigationBar: CoffeeBottomNavBar(
          onItemTapped: _onItemTapped, selectedIndex: _selectedIndex),
    );
  }

  _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(_titles[_selectedIndex]),
      actions: [
        _buildIconButton(Icons.notifications_none_rounded, () {}),
        _buildIconButton(Icons.person_outline_outlined, () {
          Navigator.pushNamed(context, accountMenuRoute);
        }),
      ],
    );
  }

  _buildIconButton(IconData icon, VoidCallback onPressed) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        padding: const EdgeInsets.all(4),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.blueGrey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(
            icon,
            color: Colors.blue,
          ),
          iconSize: 20,
          constraints: const BoxConstraints(),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }

  _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                ordersRoute,
              );
            },
            child: const ListTile(
              leading: Icon(Icons.shopping_bag_outlined),
              title: Text("Orders"),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text("Addresses"),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                wsRoute,
              );
            },
            child: const ListTile(
              leading: Icon(Icons.online_prediction_sharp),
              title: Text("WS"),
            ),
          ),
        ],
      ),
    );
  }

  _buildBody() {
    return PageView(
      controller: _pageController,
      onPageChanged: _onPageChanged,
      physics: const NeverScrollableScrollPhysics(),
      children: _screens(),
    );
  }
}
