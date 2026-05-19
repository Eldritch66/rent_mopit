import 'package:flutter/material.dart';

class CategoryHeader extends SliverPersistentHeaderDelegate {
  final List<Map<String, dynamic>> categories;
  final int selectedIndex;
  final void Function(int) onTap;

  CategoryHeader({
    required this.categories,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  double get minExtent => 64;

  @override
  double get maxExtent => 64;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFD32F2F)
                    : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFD32F2F)
                      : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    categories[index]['icon'] as IconData,
                    size: 15,
                    color: isSelected ? Colors.white : const Color(0xFF757575),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    categories[index]['label'] as String,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF757575),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(CategoryHeader old) => old.selectedIndex != selectedIndex;
}
