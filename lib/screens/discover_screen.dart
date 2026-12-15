import 'package:flutter/material.dart';
import '../data/repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

enum _Tab { specialties, programs, podcast }

/// اكتشف: تبويبات (التخصصات / البرامج الطبية / البودكاست) وشبكة من عمودين.
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  static const repo = MockRepository();
  _Tab _tab = _Tab.specialties;

  static const _gradients = [
    [AppColors.blue, Color(0xFF0A4A75)],
    [AppColors.navy, AppColors.blue],
    [AppColors.blueDark, AppColors.navy],
    [Color(0xFF1B8AD0), AppColors.blueDark],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const AppHeader(),
      SizedBox(
        height: 76,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          children: [
            for (final t in const [
              (_Tab.specialties, 'التخصصات'),
              (_Tab.programs, 'البرامج الطبية'),
              (_Tab.podcast, 'البودكاست'),
            ]) ...[
              ChoiceChip(
                label: Text(t.$2),
                selected: _tab == t.$1,
                onSelected: (_) => setState(() => _tab = t.$1),
                showCheckmark: false,
                selectedColor: AppColors.blue,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: _tab == t.$1 ? Colors.white : AppColors.navy,
                ),
                shape: StadiumBorder(side: BorderSide(color: _tab == t.$1 ? AppColors.blue : const Color(0xFFC9D6E6), width: 1.5)),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              const SizedBox(width: 10),
            ],
          ],
        ),
      ),
      Expanded(child: _tab == _Tab.specialties ? _specialtiesGrid() : _mediaGrid()),
    ]);
  }

  Widget _specialtiesGrid() {
    final items = repo.specialties();
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, mainAxisExtent: 190),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final s = items[i];
        final g = _gradients[i % _gradients.length];
        return Container(
          padding: const EdgeInsets.fromLTRB(10, 24, 10, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: g),
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
              width: 84, height: 84,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), shape: BoxShape.circle),
              child: Icon(s.icon, color: Colors.white, size: 44),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Text(s.name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, height: 1.3)),
            ),
          ]),
        );
      },
    );
  }

  Widget _mediaGrid() {
    final items = _tab == _Tab.programs ? repo.programs() : repo.podcastEpisodes();
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, mainAxisExtent: 200),
      itemCount: items.length,
      itemBuilder: (_, i) => MediaCard(items[i], width: double.infinity),
    );
  }
}
