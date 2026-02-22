import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_new_project/app_theme.dart';
import 'package:my_new_project/models/language_model.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Color primaryColor = Theme.of(context).primaryColor;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(
            top: 40,
            left: 16,
            right: 16,
            bottom: 24,
          ),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(64),
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppTheme.white,
                radius: 45,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/images/route_logo.png'),
                ),
              ),
              const SizedBox(width: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'John Safwat',
                    style: textTheme.headlineSmall!.copyWith(
                      color: AppTheme.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'johnsafwat.route@gmail.com',
                    style: textTheme.titleSmall!.copyWith(
                      color: AppTheme.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Dark Mode
              _buildProfileItem(
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: false,
                  onChanged: (value) {},
                  title: Text('Dark Mode', style: textTheme.titleLarge),
                  activeTrackColor: primaryColor,
                  inactiveTrackColor: AppTheme.lightgrey,
                  thumbColor: const WidgetStatePropertyAll(AppTheme.white),
                  trackOutlineColor: const WidgetStatePropertyAll(
                    Colors.transparent,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              _buildProfileItem(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Language', style: textTheme.titleLarge),
                  trailing: DropdownButton<String>(
                    value: 'en',
                    items: LanguageModel.languages
                        .map(
                          (language) => DropdownMenuItem(
                            value: language.code,
                            child: Text(
                              language.name,
                              style: textTheme.titleMedium!.copyWith(
                                color: primaryColor,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {},
                    underline: const SizedBox(),
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      color: primaryColor,
                      size: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/logout.svg',
                      color: AppTheme.white,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Logout',
                      style: textTheme.titleLarge!.copyWith(
                        color: AppTheme.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileItem({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primarylight, width: 1.5),
      ),
      child: child,
    );
  }
}
