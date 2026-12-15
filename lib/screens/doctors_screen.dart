import 'package:flutter/material.dart';
import '../data/repository.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/doctor_card.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});
  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  static const repo = MockRepository();
  String _query = '';
  String? _specialty;

  @override
  Widget build(BuildContext context) {
    final list = repo.doctors(specialty: _specialty, query: _query);
    final specs = {for (final d in repo.doctors()) d.specialty}.toList();
    return Column(children: [
      AppHeader(
        title: 'أطباء ميديكازون',
        bottom: TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: 'ابحث باسم الطبيب أو التخصص…',
            prefixIcon: const Icon(Icons.search, color: AppColors.muted),
            filled: true,
            fillColor: const Color(0xFFEEF4FA),
            contentPadding: const EdgeInsets.symmetric(vertical: 0),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
      ),
      SizedBox(
        height: 64,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          children: [
            for (final s in <String?>[null, ...specs]) ...[
              ChoiceChip(
                label: Text(s ?? 'الكل'),
                selected: _specialty == s,
                onSelected: (_) => setState(() => _specialty = s),
                showCheckmark: false,
                selectedColor: AppColors.blue,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _specialty == s ? Colors.white : AppColors.navy),
                shape: StadiumBorder(side: BorderSide(color: _specialty == s ? AppColors.blue : const Color(0xFFC9D6E6), width: 1.5)),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
      Expanded(
        child: list.isEmpty
            ? const Center(child: Text('لا يوجد أطباء مطابقون.', style: TextStyle(color: AppColors.muted)))
            : GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, mainAxisExtent: 308),
                itemCount: list.length,
                itemBuilder: (_, i) => DoctorCard(list[i]),
              ),
      ),
    ]);
  }
}
