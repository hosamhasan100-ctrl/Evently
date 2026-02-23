import 'package:flutter/material.dart';
import 'package:evently_app/models/language_model.dart';
import 'package:evently_app/screens/login_screen.dart'; // عشان زرار الـ Logout

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Color primaryColor = Theme.of(context).primaryColor;

    // استخدمنا SingleChildScrollView عشان نمنع الـ Overflow والـ White Screen
    return SingleChildScrollView(
      child: Column(
        children: [
          // الـ Header الأزرق
          Container(
            height: MediaQuery.of(context).size.height * 0.25,
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(64),
              ),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 40, // صغرنا الحجم شوية عشان التنسيق
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset('assets/images/route_logo.png'),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'John Safwat',
                        style: textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'johnsafwat.route@gmail.com',
                        style: textTheme.titleSmall!.copyWith(
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Dark Mode Toggle
                _buildProfileItem(
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: false,
                    onChanged: (value) {},
                    title: Text('Dark Mode', style: textTheme.titleLarge),
                    activeTrackColor: primaryColor,
                  ),
                ),

                const SizedBox(height: 16),

                // Language Selector
                _buildProfileItem(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Language', style: textTheme.titleLarge),
                    trailing: DropdownButton<String>(
                      value: 'en',
                      underline: const SizedBox(),
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: primaryColor,
                        size: 18,
                      ),
                      items: LanguageModel.languages
                          .map(
                            (language) => DropdownMenuItem(
                              value: language.code,
                              child: Text(
                                language.name,
                                style: textTheme.titleMedium!.copyWith(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {},
                    ),
                  ),
                ),

                // بدل الـ Spacer استخدمنا SizedBox كبير شوية عشان يدفع الزرار لتحت
                const SizedBox(height: 150),

                // زرار الـ Logout
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.red, // تأكد إن AppTheme.red معرف عندك
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // الرجوع لشاشة الـ Login
                    Navigator.pushReplacementNamed(
                      context,
                      LoginScreen.routeName,
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: Colors.white),
                      SizedBox(width: 16),
                      Text(
                        'Logout',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF5669FF),
          width: 1.5,
        ), // لون افتراضي لو AppTheme فيه مشكلة
      ),
      child: child,
    );
  }
}
