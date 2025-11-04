import 'package:flutter/material.dart';

class HomeNavbar extends StatelessWidget {
  const HomeNavbar({super.key});

  static const kGreen = Color(0xFF1E6B4C);
  static const kGrey = Color(0xFF9FA5B0);
  static const kSoftGrey = Color(0xFFE9ECEF);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 10),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF4F1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.coffee,
                          color: kGreen,
                          size: 24,
                        ),
                      ),
                      Positioned(
                        left: 6,
                        bottom: -2,
                        child: Container(
                          width: 24,
                          height: 3,
                          color: const Color(0xFFE7C76A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Ombe',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 26,
                      color: Colors.black54,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: const [
                _NavItem(
                  icon: Icons.home_outlined,
                  title: 'Home',
                  active: true,
                ),
                _NavItem(icon: Icons.shopping_bag_outlined, title: 'My Order'),
                _NavItem(icon: Icons.description_outlined, title: 'Blog'),
                _NavItem(icon: Icons.article_outlined, title: 'Blog Detail'),
                _NavItem(icon: Icons.favorite_border, title: 'Wishlist'),
                _NavItem(
                  icon: Icons.notifications_none,
                  title: 'Notifications (2)',
                ),
                _NavItem(
                  icon: Icons.location_on_outlined,
                  title: 'Store Locations',
                ),
                _NavItem(icon: Icons.access_time, title: 'Delivery Tracking'),
                _NavItem(
                  icon: Icons.store_mall_directory_outlined,
                  title: 'Rewards',
                ),
                _NavItem(icon: Icons.person_outline, title: 'Profile'),
                _NavItem(icon: Icons.star_border, title: 'Order Review'),
                _NavItem(icon: Icons.message_outlined, title: 'Message'),
                _NavItem(icon: Icons.grid_view_outlined, title: 'Elements'),
                _NavItem(icon: Icons.settings_outlined, title: 'Setting'),
              ],
            ),
          ),
          const Divider(height: 1, color: kSoftGrey),
          const _NavItem(
            icon: Icons.power_settings_new,
            title: 'Logout',
            color: Colors.red,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 0, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ombe Coffee App',
                  style: TextStyle(color: kGrey, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  'App Version 1.3',
                  style: TextStyle(color: Color(0xFFCBD0D5), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool active;
  final Color? color;

  const _NavItem({
    super.key,
    required this.icon,
    required this.title,
    this.active = false,
    this.color,
  });

  static const kGreen = Color(0xFF1E6B4C);
  static const kGrey = Color(0xFF9FA5B0);

  @override
  Widget build(BuildContext context) {
    final c = color ?? (active ? kGreen : kGrey);
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(horizontal: 0, vertical: -3),
      leading: Icon(icon, color: c, size: 22),
      horizontalTitleGap: 12,
      minLeadingWidth: 28,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15.5,
          color: c,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      onTap: () {},
    );
  }
}
