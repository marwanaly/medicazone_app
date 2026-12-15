import 'package:flutter/material.dart';
import '../data/repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// البحث بالعرض/الفيديو/الطبيب. البحث الحالي نصي على البيانات التجريبية.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const repo = MockRepository();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = repo.search(_query);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: TextField(
          autofocus: true,
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            hintText: 'ابحث بالعرض اللي حاسس بيه…',
            border: InputBorder.none,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.tintRed, borderRadius: BorderRadius.circular(12)),
            child: const Text(
              'لو الأعراض مفاجئة وشديدة (ألم شديد في الصدر، ضيق تنفس، ضعف في الجسم أو صعوبة في الكلام) روح الطوارئ فورًا.',
              style: TextStyle(color: Color(0xFF8E0F19), fontSize: 12.5, height: 1.6),
            ),
          ),
          const SizedBox(height: 16),
          if (_query.trim().isEmpty)
            const Text('اكتب العرض أو اسم الطبيب أو التخصص.', style: TextStyle(color: AppColors.muted))
          else if (results.isEmpty)
            const Text('لا توجد نتائج مطابقة.', style: TextStyle(color: AppColors.muted))
          else
            ...results.map((m) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    child: ListTile(
                      leading: const SizedBox(width: 56, height: 56, child: PicturePlaceholder(height: 56, icon: Icons.play_arrow_rounded)),
                      title: Text(m.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      subtitle: Text(m.subtitle, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}
