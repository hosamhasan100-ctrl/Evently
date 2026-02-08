import 'package:flutter/material.dart';
import 'package:my_new_project/widgets/default_text_form_field.dart';
import 'package:my_new_project/widgets/event_item.dart';

class favoriteTab extends StatelessWidget {
  const favoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          DefaultTextFormField(
            hintText: 'Search for event',
            suffixIconImageName: 'search',
            onChanged: (query) {},
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, index) => EventItem(),
              separatorBuilder: (_, _) => SizedBox(height: 16),
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
