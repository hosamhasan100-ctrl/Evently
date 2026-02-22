import 'package:flutter/material.dart';
import 'package:my_new_project/tabs/home/home_header.dart';
import 'package:my_new_project/widgets/event_item.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> eventsData = [
      {
        'image': 'birthday',
        'title': 'This is a Birthday Party',
        'day': '21',
        'month': 'Jan',
      },
      {
        'image': 'meeting',
        'title': 'Meeting for Updating Development',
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

    return Column(
      children: [
        const HomeHeader(),

        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

            itemCount: eventsData.length,

            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return EventItem(
                imageName: eventsData[index]['image']!,
                title: eventsData[index]['title']!,
                dateDay: eventsData[index]['day']!,
                dateMonth: eventsData[index]['month']!,
              );
            },
          ),
        ),
      ],
    );
  }
}
