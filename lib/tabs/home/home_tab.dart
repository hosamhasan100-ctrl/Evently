import 'package:flutter/material.dart';
import 'package:evently_app/tabs/home/home_header.dart';
import 'package:evently_app/widgets/event_item.dart';

// نصيحة: اعمل Model للايفنت في ملف منفصل
class EventModel {
  String image, title, day, month, category;
  EventModel({
    required this.image,
    required this.title,
    required this.day,
    required this.month,
    required this.category,
  });
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String selectedCategory = 'All';

  // قائمة البيانات باستخدام الـ Model
  final List<EventModel> allEvents = [
    EventModel(
      image: 'birthday',
      title: 'This is a Birthday Party',
      day: '21',
      month: 'Jan',
      category: 'Birthday',
    ),
    EventModel(
      image: 'meeting',
      title: 'Meeting for Updating Development',
      day: '22',
      month: 'Jan',
      category: 'Meeting',
    ),
    EventModel(
      image: 'exhibition',
      title: 'Discover unique exhibitions',
      day: '23',
      month: 'Jan',
      category: 'Exhibition',
    ),
    EventModel(
      image: 'sport',
      title: 'Football Match Tournament',
      day: '25',
      month: 'Jan',
      category: 'Sport',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // عملية الفلترة
    List<EventModel> filteredEvents = selectedCategory == 'All'
        ? allEvents
        : allEvents
              .where((event) => event.category == selectedCategory)
              .toList();

    return Column(
      children: [
        HomeHeader(
          onCategoryChanged: (newCategory) {
            setState(() {
              selectedCategory = newCategory;
            });
          },
        ),

        Expanded(
          child: filteredEvents.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  itemCount: filteredEvents.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return EventItem(
                      imageName: filteredEvents[index].image,
                      title: filteredEvents[index].title,
                      dateDay: filteredEvents[index].day,
                      dateMonth: filteredEvents[index].month,
                    );
                  },
                ),
        ),
      ],
    );
  }

  // ويدجت بسيطة لو مفيش بيانات
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            "No Events Found",
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
