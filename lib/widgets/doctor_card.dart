import 'package:flutter/material.dart';
import '../data/models.dart';
import '../screens/booking_sheet.dart';
import '../screens/doctor_profile_screen.dart';
import '../theme/app_theme.dart';
import 'common.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard(this.doctor, {super.key});
  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const PicturePlaceholder(height: 110, icon: Icons.person_outline),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(children: [
              Text(doctor.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, height: 1.4)),
              Text(doctor.specialty,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(40)),
                  onPressed: () => showBookingSheet(context, doctor),
                  child: const Text('احجز موعد'),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 40,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(40)),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => DoctorProfileScreen(doctor: doctor)),
                  ),
                  child: const Text('ملف الطبيب'),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

/// صف أفقي مصغّر للأطباء في الرئيسية.
class DoctorsRow extends StatelessWidget {
  const DoctorsRow({super.key, required this.doctors});
  final List<Doctor> doctors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: doctors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final d = doctors[i];
          return SizedBox(
            width: 150,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => DoctorProfileScreen(doctor: d)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(children: [
                    const PicturePlaceholder(circle: true, size: 72, icon: Icons.person_outline),
                    const SizedBox(height: 8),
                    Text(d.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                    Text(d.specialty,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                    const Spacer(),
                    SizedBox(
                      height: 36,
                      child: FilledButton.tonal(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(36),
                          backgroundColor: AppColors.tint,
                          foregroundColor: AppColors.blueDark,
                        ),
                        onPressed: () => showBookingSheet(context, d),
                        child: const Text('احجز موعد'),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
