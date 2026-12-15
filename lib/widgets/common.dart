import 'package:flutter/material.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';

/// رأس الشاشة: اللوجو يمين، وزرار القائمة الجانبية شمال (التصميم المعتمد).
class AppHeader extends StatelessWidget {
  const AppHeader({super.key, this.title, this.bottom});
  final String? title;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 8, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/images/logo.png', height: 56),
              const Spacer(),
              IconButton.filledTonal(
                tooltip: 'القائمة',
                onPressed: () => Scaffold.of(context).openEndDrawer(),
                icon: const Icon(Icons.menu_rounded, color: AppColors.blue),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.tint,
                  fixedSize: const Size(44, 44),
                ),
              ),
            ],
          ),
          if (title != null) ...[
            const SizedBox(height: 10),
            Text(title!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          ],
          if (bottom != null) ...[const SizedBox(height: 12), bottom!],
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.onSeeAll});
  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700))),
          if (onSeeAll != null)
            TextButton(onPressed: onSeeAll, child: const Text('عرض الكل')),
        ],
      ),
    );
  }
}

/// مربع بحث للعرض فقط؛ الضغط عليه يفتح شاشة البحث.
class FakeSearchField extends StatelessWidget {
  const FakeSearchField({super.key, required this.hint, required this.onTap});
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: hint,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: const Color(0xFFEEF4FA), borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            const Icon(Icons.search, color: AppColors.muted),
            const SizedBox(width: 8),
            Expanded(child: Text(hint, style: const TextStyle(color: AppColors.muted, fontSize: 14))),
          ]),
        ),
      ),
    );
  }
}

/// مكان صورة الطبيب/الفيديو إلى أن تتوفر الصور من الـ API.
class PicturePlaceholder extends StatelessWidget {
  const PicturePlaceholder({super.key, this.height = 96, this.circle = false, this.icon, this.size});
  final double height;
  final bool circle;
  final IconData? icon;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      width: circle ? size : double.infinity,
      height: circle ? size : height,
      decoration: BoxDecoration(color: AppColors.placeholder, shape: circle ? BoxShape.circle : BoxShape.rectangle),
      alignment: Alignment.center,
      child: icon == null ? null : Icon(icon, color: AppColors.blueDark, size: circle ? (size! * 0.5) : 36),
    );
    return box;
  }
}

class MediaCard extends StatelessWidget {
  const MediaCard(this.item, {super.key, this.width = 168, this.onTap});
  final MediaItem item;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(alignment: Alignment.center, children: [
                const PicturePlaceholder(height: 96),
                Container(
                  width: 40, height: 40,
                  decoration: const BoxDecoration(color: AppColors.red, shape: BoxShape.circle),
                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                child: SizedBox(
                  height: 58,
                  child: Text(item.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.5)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 2, 10, 10),
                child: Text(item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// صف أفقي من كروت الفيديو.
class MediaRow extends StatelessWidget {
  const MediaRow({super.key, required this.items});
  final List<MediaItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 212,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => MediaCard(items[i]),
      ),
    );
  }
}

class SpecialtyIconCircle extends StatelessWidget {
  const SpecialtyIconCircle(this.s, {super.key, this.size = 44, this.onDark = false});
  final Specialty s;
  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color = onDark ? Colors.white : (s.isHeart ? AppColors.red : AppColors.blue);
    final bg = onDark
        ? Colors.white.withOpacity(0.18)
        : (s.isHeart ? AppColors.tintRed : AppColors.tint);
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(s.icon, color: color, size: size * 0.52),
    );
  }
}
