import 'package:flutter/material.dart';
import 'package:my_new_project/tabs/home/home_header.dart';

class HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeHeader(),
        Expanded(
          child: ListView.separated(
            itemBuilder: (_, index) => EventItem(),
            separatorBuilder: (_, _) => SizedBox(height: 16),
            itemCount: 10,
          ),
        ),
        // Your home tab content here
      ],
    );
  }
}
