import 'package:flutter/material.dart';
import '../data/repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class SpecialtiesScreen extends StatelessWidget {
  const SpecialtiesScreen({super.key});
  static const repo = MockRepository();

  @override
  Widget build(BuildContext context) {
    final items = repo.specialties();
    return Column(children: [
      const AppHeader(title: 'التخصصات الطبية'),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, mainAxisExtent: 160),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final s = items[i];
            return Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 16, 10, 12),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    SpecialtyIconCircle(s, size: 60),
                    const SizedBox(height: 8),
                    Text(s.name, textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
                      Text('اكتشف الآن', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.blue)),
                      Icon(Icons.chevron_left, size: 16, color: AppColors.blue),
                    ]),
                  ]),
                ),
              ),
            );
          },
        ),
      ),
    ]);
  }
}
