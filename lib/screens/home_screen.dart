import 'package:flutter/material.dart';
import '../data/models.dart';
import '../data/repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/doctor_card.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onOpenTab});
  final void Function(int tab) onOpenTab;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const repo = MockRepository();
  final _pager = PageController(viewportFraction: 0.86);
  int _page = 0;

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

  void _openSearch() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen()));

  @override
  Widget build(BuildContext context) {
    final slides = <MediaItem>[
      repo.podcastEpisodes().first,
      repo.programs().first,
      repo.podcastEpisodes()[1],
    ];
    const colors = [AppColors.blue, AppColors.blueDark, AppColors.navy];
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        AppHeader(
          bottom: Column(children: [
            FakeSearchField(hint: 'ابحث بالعرض اللي حاسس بيه… مثلًا: صداع، كحة', onTap: _openSearch),
            const SizedBox(height: 10),
            Row(children: [
              for (final label in const ['طبيب', 'مركز طبي', 'مستشفى']) ...[
                Expanded(
                  child: FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(40),
                      backgroundColor: AppColors.tint,
                      foregroundColor: AppColors.blueDark,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: label == 'طبيب' ? () => widget.onOpenTab(2) : _openSearch,
                    child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  ),
                ),
                if (label != 'مستشفى') const SizedBox(width: 8),
              ],
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 150,
          child: PageView.builder(
            controller: _pager,
            itemCount: slides.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: _Slide(item: slides[i], color: colors[i]),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < slides.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _page ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == _page ? AppColors.blue : const Color(0xFFC9D6E6),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ]),
        SectionHeader('التخصصات الطبية', onSeeAll: () => widget.onOpenTab(3)),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: repo.specialties().length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final s = repo.specialties()[i];
              return Container(
                width: 96,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Column(children: [
                  SpecialtyIconCircle(s),
                  const SizedBox(height: 6),
                  Text(s.name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, height: 1.4)),
                ]),
              );
            },
          ),
        ),
        const SectionHeader('أحدث الفيديوهات'),
        MediaRow(items: repo.latestVideos()),
        const SectionHeader('البرامج الطبية'),
        MediaRow(items: repo.programs()),
        const SectionHeader('ميديكازون بودكاست'),
        MediaRow(items: repo.podcastEpisodes()),
        const SectionHeader('الأكثر مشاهدة'),
        MediaRow(items: repo.mostWatched()),
        SectionHeader('أطباء ميديكازون', onSeeAll: () => widget.onOpenTab(2)),
        DoctorsRow(doctors: repo.doctors().take(6).toList()),
        const SectionHeader('الأسئلة الشائعة'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(children: [
            for (final f in repo.faqs())
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    title: Text(f.question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(f.answer, style: const TextStyle(fontSize: 13, height: 1.7, color: AppColors.muted))],
                  ),
                ),
              ),
          ]),
        ),
      ],
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({required this.item, required this.color});
  final MediaItem item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final label = item.kind == MediaKind.program ? 'برنامج طبي' : 'بودكاست';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(color: AppColors.red, borderRadius: BorderRadius.circular(10)),
            child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(height: 6),
          Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700, height: 1.4)),
          const SizedBox(height: 4),
          Text(item.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }
}
