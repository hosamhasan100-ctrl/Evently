import 'package:flutter/material.dart';
import 'package:my_new_project/widgets/default_text_form_field.dart';
import 'package:my_new_project/widgets/event_item.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> favoriteEvents = [
      {
        'image': 'birthday',
        'title': 'This is a Birthday Party',
        'day': '21',
        'month': 'Jan',
      },
      {
        'image': 'meeting',
        'title': 'Meeting for Updating The Development Method',
        'day': '22',
        'month': 'Jan',
      },
      {
        'image': 'exhibition',
        'title': 'Discover unique exhibitions and talents',
        'day': '23',
        'month': 'Jan',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),

          DefaultTextFormField(
            hintText: 'Search for event',
            suffixIconImageName: 'search',
            onChanged: (query) {},
          ),

          const SizedBox(height: 16),

          Expanded(
            child: ListView.separated(
              itemCount: favoriteEvents.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, index) {
                return EventItem(
                  imageName: favoriteEvents[index]['image']!,
                  title: favoriteEvents[index]['title']!,
                  dateDay: favoriteEvents[index]['day']!,
                  dateMonth: favoriteEvents[index]['month']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
