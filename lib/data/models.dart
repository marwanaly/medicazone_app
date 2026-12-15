import 'package:flutter/material.dart';

class Specialty {
  const Specialty(this.name, this.icon);
  final String name;
  final IconData icon;
  bool get isHeart => name.contains('قلب');
}

class Doctor {
  const Doctor(this.name, this.specialty);
  final String name;
  final String specialty;
}

enum MediaKind { video, podcast, program }

class MediaItem {
  const MediaItem(this.title, this.subtitle, {this.kind = MediaKind.video});
  final String title;
  final String subtitle; // اسم الطبيب · التخصص
  final MediaKind kind;
}

class FaqItem {
  const FaqItem(this.question, this.answer);
  final String question;
  final String answer;
}
