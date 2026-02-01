import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CatagoryModel extends StatelessWidget {
  const CatagoryModel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class CategoryModel {
  String id;
  String name;
  IconData icon;
  String imageName;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageName,
  });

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
  ];
}
