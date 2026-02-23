import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String name;
  final IconData icon;
  final String imageName;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageName,
  });

  // قائمة التصنيفات
  static List<CategoryModel> categories = [
    CategoryModel(
      id: '1',
      name: 'Sport',
      icon: Icons.sports_basketball_outlined,
      imageName: 'sport',
    ),
    CategoryModel(
      id: '2',
      name: 'Birthday',
      icon: Icons.cake_outlined,
      imageName: 'birthday',
    ),
    CategoryModel(
      id: '3',
      name: 'Meeting',
      icon: Icons.business_center_outlined,
      imageName: 'meeting',
    ),
    CategoryModel(
      id: '4',
      name: 'Gaming',
      icon: Icons.videogame_asset_outlined,
      imageName: 'gaming',
    ),
    CategoryModel(
      id: '5',
      name: 'Eating',
      icon: Icons.restaurant_outlined,
      imageName: 'eating',
    ),
    CategoryModel(
      id: '6',
      name: 'Holiday',
      icon: Icons.beach_access_outlined,
      imageName: 'holiday',
    ),
  ];
}
