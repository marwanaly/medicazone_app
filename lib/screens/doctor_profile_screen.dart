import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'booking_sheet.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key, required this.doctor});
  final Doctor doctor;

  void _soon(BuildContext context, String what) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$what سيتوفر بعد ربط بيانات العيادة')));
  }

  @override
  Widget build(BuildContext context) {
    final pureName = doctor.name.replaceAll(RegExp(r'^(أ\.د|د)/\s*'), '');
    final episodes = [...podcastEpisodes, ...mostWatched, ...latestVideos]
        .where((m) => m.subtitle.contains(pureName))
        .toList();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _Hero(doctor: doctor),
          Transform.translate(
            offset: const Offset(0, -28),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: const [
                  _Stat('—', 'فيديو'),
                  SizedBox(width: 10),
                  _Stat('—', 'حلقة بودكاست'),
                  SizedBox(width: 10),
                  _Stat('—', 'سنة خبرة'),
                ]),
                const SizedBox(height: 20),
                const _Card(title: 'نبذة عن الطبيب', child: Text('ستظهر نبذة الطبيب ومؤهلاته بعد ربط البيانات.', style: TextStyle(color: AppColors.muted, height: 1.8))),
                const SizedBox(height: 16),
                const _Card(
                  title: 'العيادة والمواعيد',
                  child: Text('عنوان العيادة وأيام الكشف ستظهر بعد ربط البيانات.', style: TextStyle(color: AppColors.muted, height: 1.8)),
                ),
              ]),
            ),
          ),
          SectionHeader('حلقات ${doctor.name}'),
          if (episodes.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('لا توجد حلقات معروضة لهذا الطبيب حاليًا.', style: TextStyle(color: AppColors.muted)),
            )
          else
            MediaRow(items: episodes),
          const SizedBox(height: 24),
        ],
      ),
      bottomNavigationBar: Material(
        color: Colors.white,
        elevation: 8,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Row(children: [
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: () => showBookingSheet(context, doctor),
                  child: const Text('اطلب حجز', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(width: 10),
              _SquareButton(icon: Icons.call_outlined, label: 'اتصال بالعيادة', onTap: () => _soon(context, 'رقم العيادة')),
              const SizedBox(width: 10),
              _SquareButton(icon: Icons.chat_outlined, label: 'واتساب', onTap: () => _soon(context, 'رقم واتساب')),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.doctor});
  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 12, 20, 56),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1B8AD0), AppColors.blue, Color(0xFF0A3F66)],
        ),
      ),
      child: Column(children: [
        Row(children: [
          IconButton.filledTonal(
            tooltip: 'رجوع',
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
            style: IconButton.styleFrom(backgroundColor: Colors.white24, fixedSize: const Size(44, 44)),
          ),
          const Spacer(),
          IconButton.filledTonal(
            tooltip: 'حفظ الطبيب',
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
            style: IconButton.styleFrom(backgroundColor: Colors.white24, fixedSize: const Size(44, 44)),
          ),
        ]),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: const PicturePlaceholder(circle: true, size: 104, icon: Icons.person_outline),
        ),
        const SizedBox(height: 10),
        Text(doctor.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(14)),
          child: Text(doctor.specialty, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: const Text('طبيب موثّق من ميديكازون',
              style: TextStyle(color: AppColors.blueDark, fontWeight: FontWeight.w700, fontSize: 12)),
        ),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppColors.navy.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 2))],
        ),
        child: Column(children: [
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.blue)),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        child,
      ]),
    );
  }
}

class _SquareButton extends StatelessWidget {
  const _SquareButton({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52, height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(minimumSize: const Size(52, 52), padding: EdgeInsets.zero),
        child: Icon(icon, semanticLabel: label),
      ),
    );
  }
}
