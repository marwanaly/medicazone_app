import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'account_screen.dart';
import 'discover_screen.dart';
import 'doctors_screen.dart';
import 'home_screen.dart';
import 'specialties_screen.dart';

/// الهيكل الرئيسي: شريط سفلي بخمسة أقسام + قائمة جانبية من الشمال.
class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  final _key = GlobalKey<ScaffoldState>();

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onOpenTab: _go),
      const DiscoverScreen(),
      const DoctorsScreen(),
      const SpecialtiesScreen(),
      const AccountScreen(),
    ];
    return Scaffold(
      key: _key,
      endDrawer: _SideMenu(onSelectTab: (i) {
        Navigator.of(context).pop();
        _go(i);
      }),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'اكتشف'),
          NavigationDestination(icon: Icon(Icons.medical_services_outlined), selectedIcon: Icon(Icons.medical_services), label: 'الأطباء'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view_rounded), label: 'التخصصات الطبية'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حسابي'),
        ],
      ),
    );
  }
}

class _SideMenu extends StatelessWidget {
  const _SideMenu({required this.onSelectTab});
  final void Function(int tab) onSelectTab;

  @override
  Widget build(BuildContext context) {
    void soon(String name) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$name — قريبًا')));
    }

    final items = <(String, VoidCallback)>[
      ('التخصصات الطبية', () => onSelectTab(3)),
      ('أطباء ميديكازون', () => onSelectTab(2)),
      ('حلقات البودكاست', () => onSelectTab(1)),
      ('البرامج الطبية', () => onSelectTab(1)),
      ('سلامة .. منصة الدعم النفسي', () => soon('سلامة')),
      ('اسأل طبيبك', () => soon('اسأل طبيبك')),
      ('عن ميديكازون', () => soon('عن ميديكازون')),
      ('تواصل معنا', () => soon('تواصل معنا')),
    ];
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
            child: Row(children: [
              Image.asset('assets/images/logo.png', height: 56),
              const Spacer(),
              IconButton(
                tooltip: 'إغلاق القائمة',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ]),
          ),
          const Divider(height: 1, color: AppColors.line),
          Expanded(
            child: ListView(children: [
              for (final it in items)
                ListTile(
                  minVerticalPadding: 14,
                  title: Text(it.$1, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  trailing: const Icon(Icons.chevron_left, color: AppColors.muted),
                  onTap: it.$2,
                ),
            ]),
          ),
        ]),
      ),
    );
  }
}
