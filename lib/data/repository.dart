import 'mock_data.dart';
import 'models.dart';

/// واجهة الوصول للبيانات. حالياً بيانات تجريبية؛ في مرحلة الربط
/// نكتب نسخة ثانية تتحدث مع API ميديكازون من غير تغيير الشاشات.
abstract class MedicazoneRepository {
  List<Specialty> specialties();
  List<Doctor> doctors({String? specialty, String query = ''});
  List<MediaItem> latestVideos();
  List<MediaItem> programs();
  List<MediaItem> podcastEpisodes();
  List<MediaItem> mostWatched();
  List<FaqItem> faqs();
  List<MediaItem> search(String query);
}

class MockRepository implements MedicazoneRepository {
  const MockRepository();

  @override
  List<Specialty> specialties() => specialties_;

  @override
  List<Doctor> doctors({String? specialty, String query = ''}) {
    final q = query.trim();
    return doctors_.where((d) {
      final okSpec = specialty == null || d.specialty == specialty;
      final okQuery = q.isEmpty || d.name.contains(q) || d.specialty.contains(q);
      return okSpec && okQuery;
    }).toList();
  }

  @override
  List<MediaItem> latestVideos() => latestVideos_;
  @override
  List<MediaItem> programs() => programs_;
  @override
  List<MediaItem> podcastEpisodes() => podcastEpisodes_;
  @override
  List<MediaItem> mostWatched() => mostWatched_;
  @override
  List<FaqItem> faqs() => faqs_;

  @override
  List<MediaItem> search(String query) {
    final q = query.trim();
    if (q.isEmpty) return const [];
    final all = [...latestVideos_, ...podcastEpisodes_, ...programs_, ...mostWatched_];
    return all.where((m) => m.title.contains(q) || m.subtitle.contains(q)).toList();
  }
}

// أسماء مستعارة لتفادي تعارض الأسماء مع دوال الواجهة أعلاه.
final specialties_ = specialties;
final doctors_ = doctors;
final latestVideos_ = latestVideos;
final programs_ = programs;
final podcastEpisodes_ = podcastEpisodes;
final mostWatched_ = mostWatched;
final faqs_ = faqs;
