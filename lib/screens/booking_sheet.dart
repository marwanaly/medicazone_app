import 'package:flutter/material.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';

/// طلب حجز (المرحلة الأولى): المستخدم يرسل طلبًا ويتواصل معه فريق ميديكازون.
/// لاحقًا يتحول لحجز كامل بنفس الشاشات. الإرسال هنا تجريبي (TODO: ربطه بالـ API).
Future<void> showBookingSheet(BuildContext context, Doctor doctor) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: _BookingForm(doctor: doctor),
    ),
  );
}

class _BookingForm extends StatefulWidget {
  const _BookingForm({required this.doctor});
  final Doctor doctor;

  @override
  State<_BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<_BookingForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _reason = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _reason.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // TODO(api): إرسال الطلب إلى نظام الحجز (booking.medicazone.org).
    setState(() => _sent = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_sent) {
      return Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_circle, color: AppColors.blue, size: 64),
          const SizedBox(height: 12),
          const Text('تم إرسال طلب الحجز', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text('سيتواصل معك فريق ميديكازون لتأكيد الموعد مع ${widget.doctor.name}.',
              textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, height: 1.6)),
          const SizedBox(height: 20),
          OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('تمام')),
        ]),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Form(
        key: _formKey,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('طلب حجز مع ${widget.doctor.name}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          Text(widget.doctor.specialty, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 16),
          TextFormField(
            controller: _name,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'الاسم بالكامل', border: OutlineInputBorder()),
            validator: (v) => (v == null || v.trim().length < 3) ? 'اكتب اسمك' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'رقم الهاتف', border: OutlineInputBorder()),
            validator: (v) => (v == null || v.replaceAll(RegExp(r'\D'), '').length < 10) ? 'اكتب رقم هاتف صحيح' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _reason,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'سبب الزيارة (اختياري)', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 18),
          FilledButton(onPressed: _submit, child: const Text('إرسال طلب الحجز')),
        ]),
      ),
    );
  }
}
