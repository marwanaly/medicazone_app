import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const AppHeader(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: _ProfileCard(),
        ),
        const SectionHeader('حجوزاتي'),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _BookingCard()),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: const [
              _Tile(Icons.bookmark_border, 'قائمتي', 'فيديوهات وحلقات محفوظة'),
              _Tile(Icons.download_outlined, 'التحميلات', 'للمشاهدة بدون إنترنت'),
              _Tile(Icons.star_border, 'الأطباء المفضلون', 'أطباء تتابعهم'),
              _Tile(Icons.history, 'سجل المشاهدة', 'كمّل من حيث توقفت'),
            ],
          ),
        ),
        const SectionHeader('الإعدادات'),
        const _Group(children: [
          _Row(Icons.notifications_none, 'الإشعارات'),
          _Row(Icons.language, 'اللغة', trailing: 'العربية'),
          _Row(Icons.shield_outlined, 'الخصوصية والأمان'),
        ]),
        const SectionHeader('المساعدة'),
        const _Group(children: [
          _Row(Icons.help_outline, 'الأسئلة الشائعة'),
          _Row(Icons.chat_bubble_outline, 'تواصل معنا'),
          _Row(Icons.info_outline, 'عن ميديكازون'),
        ]),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [AppColors.navy, Color(0xFF0A3F66)]),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.medical_services_outlined, color: Colors.white, size: 28),
              const SizedBox(height: 10),
              const Text('أنت طبيب؟ انضم لأطباء ميديكازون',
                  style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('اظهر لآلاف المرضى بمحتواك الطبي، ويحجزوا معاك مباشرة.',
                  style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.7)),
              const SizedBox(height: 12),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(130, 44)),
                onPressed: () {},
                child: const Text('انضم الآن'),
              ),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.red,
              side: const BorderSide(color: Color(0xFFF2C4C8), width: 1.5),
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text('تسجيل الخروج'),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 24, top: 4),
          child: Center(child: Text('جميع الحقوق محفوظة لميديكازون 2016-2026', style: TextStyle(fontSize: 12, color: AppColors.muted))),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1B8AD0), AppColors.blue, Color(0xFF0A3F66)],
        ),
      ),
      child: Column(children: [
        Row(children: [
          const CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Text('م', style: TextStyle(color: AppColors.blue, fontSize: 28, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('زائر ميديكازون', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
              Text('سجّل الدخول لمتابعة حجوزاتك', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ]),
          ),
          IconButton.filledTonal(
            tooltip: 'تعديل الملف الشخصي',
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, color: Colors.white),
            style: IconButton.styleFrom(backgroundColor: Colors.white24, fixedSize: const Size(44, 44)),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: const [
          _Count('—', 'حجوزاتي'),
          SizedBox(width: 8),
          _Count('—', 'فيديوهات محفوظة'),
          SizedBox(width: 8),
          _Count('—', 'أطباء مفضلون'),
        ]),
      ]),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count(this.value, this.label);
  final String value;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.16), borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ]),
      ),
    );
  }
}

/// كارت حجز تجريبي بخطوات التتبع (طلب ← تواصل الفريق ← تأكيد).
class _BookingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const PicturePlaceholder(circle: true, size: 52, icon: Icons.person_outline),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('د/ أحمد عبد البارى', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              Text('مسالك بولية', style: TextStyle(fontSize: 12, color: AppColors.muted)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: AppColors.tint, borderRadius: BorderRadius.circular(12)),
            child: const Text('تم التواصل', style: TextStyle(color: AppColors.blueDark, fontSize: 12, fontWeight: FontWeight.w700)),
          ),
        ]),
        const SizedBox(height: 16),
        const _Stepper(current: 1, labels: ['تم إرسال الطلب', 'تواصل فريق ميديكازون', 'تأكيد الموعد']),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(44)),
              onPressed: () {},
              icon: const Icon(Icons.call_outlined, size: 18),
              label: const Text('اتصل بالعيادة'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: OutlinedButton(style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(44)), onPressed: () {}, child: const Text('التفاصيل'))),
        ]),
      ]),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.current, required this.labels});
  final int current;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final n = labels.length;
    return Column(children: [
      Row(children: [
        for (var i = 0; i < n; i++) ...[
          _Dot(state: i < current ? 2 : (i == current ? 1 : 0)),
          if (i < n - 1)
            Expanded(child: Container(height: 3, color: i < current ? AppColors.blue : const Color(0xFFC9D6E6))),
        ],
      ]),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < n; i++)
            Text(labels[i],
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: i == current ? FontWeight.w700 : FontWeight.w600,
                  color: i <= current ? AppColors.navy : AppColors.muted,
                )),
        ],
      ),
    ]);
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.state}); // 0 لاحقًا، 1 الحالية، 2 منتهية
  final int state;
  @override
  Widget build(BuildContext context) {
    final color = state == 0 ? const Color(0xFFC9D6E6) : AppColors.blue;
    return Container(
      width: 25, height: 25,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: state == 1 ? [BoxShadow(color: AppColors.blue.withOpacity(0.25), spreadRadius: 4)] : null,
      ),
      child: state == 2
          ? const Icon(Icons.check, color: Colors.white, size: 15)
          : (state == 1 ? const Center(child: CircleAvatar(radius: 4, backgroundColor: Colors.white)) : null),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: AppColors.tint, borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: AppColors.blue),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            ]),
          ]),
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(children: children),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.icon, this.title, {this.trailing});
  final IconData icon;
  final String title;
  final String? trailing;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(color: const Color(0xFFEEF4FA), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: AppColors.blue, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (trailing != null) Text(trailing!, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
        const Icon(Icons.chevron_left, color: AppColors.muted),
      ]),
      onTap: () {},
    );
  }
}
