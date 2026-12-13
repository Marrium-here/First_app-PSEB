import 'package:flutter/widgets.dart';

class MenuCard {
  final String name;
  final int price;
  final String description;
  final IconData icon;
  const MenuCard({
    required this.name,
    required this.price,
    required this.description,
    required this.icon,
  });
}
