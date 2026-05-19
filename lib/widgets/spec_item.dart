import 'package:flutter/material.dart';

class SpecItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sublabel;

  const SpecItem({
    super.key,
    required this.icon,
    required this.label,
    required this.sublabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 16, color: const Color(0xFFD32F2F)),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        Text(
          sublabel,
          style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E)),
        ),
      ],
    );
  }
}

class SpecDivider extends StatelessWidget {
  const SpecDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 36, width: 1, color: const Color(0xFFE0E0E0));
  }
}
