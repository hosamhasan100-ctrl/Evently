import 'package:flutter/material.dart';
import 'package:evently_app/models/catagory_model.dart';
import 'package:evently_app/tabs/home/tab_item.dart';

class HomeHeader extends StatefulWidget {
  final Function(String newCategory) onCategoryChanged;

  const HomeHeader({super.key, required this.onCategoryChanged});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // افترضنا هنا إن الـ Header محطوط جوه Container أزرق أو الـ Theme مهيأ لده
    TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome Back ✨',
            style: textTheme.titleSmall?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          Text(
            'User Name',
            style: textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // شريط الـ Tabs
          SizedBox(
            height: 50, // تحديد طول معين للـ TabBar
            child: DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent, // بنشيل الخط اللي تحت
                labelPadding: const EdgeInsets.only(right: 12),
                onTap: (index) {
                  if (selectedIndex == index) {
                    return; // عشان ميعملش ريلود لو داس على نفس الـ Tab
                  }

                  setState(() {
                    selectedIndex = index;
                  });

                  // الفلترة
                  String categoryName = (index == 0)
                      ? 'All'
                      : CategoryModel.categories[index - 1].name;

                  widget.onCategoryChanged(categoryName);
                },
                tabs: [
                  TabItem(
                    label: 'All',
                    icon: Icons.grid_view_rounded,
                    isSelected: selectedIndex == 0,
                  ),
                  ...CategoryModel.categories.asMap().entries.map((entry) {
                    int idx = entry.key + 1;
                    var category = entry.value;
                    return TabItem(
                      label: category.name,
                      icon: category.icon,
                      isSelected: selectedIndex == idx,
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
