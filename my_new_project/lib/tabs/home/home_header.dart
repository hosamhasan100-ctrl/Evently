import 'package:flutter/material.dart';
import 'package:my_new_project/models/catagory_model.dart';
import 'package:my_new_project/tabs/home/tab_item.dart';

class HomeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome Back ✨', style: textTheme.titleSmall),
            SizedBox(height: 4),
            Text('User Name', style: textTheme.titleLarge),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: DefaultTabController(
                length: CategoryModel.categories.length + 1,
                child: TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorColor: Colors.transparent,
                  labelPadding: EdgeInsets.only(right: 8),
                  tabs: [
                    TabItem(
                      label: 'ALL',
                      icon: Icons.category_outlined,
                      isSelected: true,
                    ),
                    ...CategoryModel.categories.map(
                      (category) => TabItem(
                        label: category.name,
                        icon: category.icon,
                        isSelected: false,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
