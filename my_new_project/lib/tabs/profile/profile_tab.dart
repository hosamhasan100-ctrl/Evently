import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_new_project/app_theme.dart';
import 'package:my_new_project/models/language_model.dart';

class ProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage('assets/images/route_logo.png'),
            radius: 52,
          ),
          SizedBox(height: 16),
          Text(
            'username',
            style: textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text('useremail@gmail.com', style: textTheme.titleSmall),
          SizedBox(height: 32),
          SwitchListTile(
            value: true,
            onChanged: (value) {},
            title: Text('Dark Mode'),

            activeTrackColor: Theme.of(context).primaryColor,
            inactiveTrackColor: AppTheme.lightgrey,
            thumbColor: WidgetStatePropertyAll(AppTheme.white),
            trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
          ),
          SizedBox(height: 16),
          ListTile(
            title: Text('Language'),
            trailing: DropdownButton(
              value: 'en',
              items: LanguageModel.languages
                  .map(
                    (language) => DropdownMenuItem(
                      value: language.code,
                      child: Text(language.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {},
              dropdownColor: AppTheme.white,
              borderRadius: BorderRadius.circular(16),
              underline: SizedBox(),
            ),
          ),
          SizedBox(height: 16),
          ListTile(
            title: Text('Logout'),
            trailing: SvgPicture.asset(
              'assets/icons/logout.svg',
              height: 24,
              width: 24,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }
}
