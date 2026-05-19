import 'package:flutter/material.dart';
import '../data/car_data.dart';
import '../models/car_model.dart';
import '../widgets/car_card.dart';
import '../widgets/category_header.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;

  List<CarModel> get _filteredCars {
    if (_selectedCategoryIndex == 0) return allCars;
    final selectedLabel =
        carCategories[_selectedCategoryIndex]['label'] as String;
    return allCars.where((car) => car.category == selectedLabel).toList();
  }

  void _onCategorySelected(int index) {
    setState(() => _selectedCategoryIndex = index);
  }

  void _onCarTapped(CarModel car) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(car: car)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [_buildAppBar(), _buildCategoryHeader(), _buildCarList()],
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 160,
      pinned: true,
      backgroundColor: const Color(0xFF1A1A1A),
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A1A1A), Color(0xFFB71C1C)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBarTop(),
                  const SizedBox(height: 16),
                  _buildAppBarTitle(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBarTop() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xFFD32F2F),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.directions_car,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Rent Mopit',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildAppBarTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Temukan mobil',
          style: TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
        ),
        Text(
          'Sempurna Untukmu',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  SliverPersistentHeader _buildCategoryHeader() {
    return SliverPersistentHeader(
      pinned: true,
      delegate: CategoryHeader(
        categories: carCategories,
        selectedIndex: _selectedCategoryIndex,
        onTap: _onCategorySelected,
      ),
    );
  }

  SliverPadding _buildCarList() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => CarCard(
            car: _filteredCars[index],
            onTap: () => _onCarTapped(_filteredCars[index]),
          ),
          childCount: _filteredCars.length,
        ),
      ),
    );
  }
}
