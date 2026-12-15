import 'package:flutter/material.dart';
import 'models.dart';

/// بيانات مأخوذة من موقع medicazone.org كبداية.
/// سيتم استبدالها بطبقة API حقيقية في مرحلة ربط البيانات (انظر lib/data/repository.dart).
const specialties = <Specialty>[
  Specialty('ذكورة وعقم', Icons.male),
  Specialty('نساء وتوليد', Icons.female),
  Specialty('طب العيون', Icons.visibility_outlined),
  Specialty('أسنان', Icons.medical_services_outlined),
  Specialty('قلب أوعية دموية', Icons.favorite_border),
  Specialty('الطب النفسي', Icons.psychology_outlined),
  Specialty('جراحات اطفال', Icons.child_care),
  Specialty('جراحات تجميل', Icons.auto_awesome_outlined),
  Specialty('جراحات سمنة', Icons.monitor_weight_outlined),
  Specialty('عمود فقري', Icons.accessibility_new),
  Specialty('جراحات قلب وصدر', Icons.monitor_heart_outlined),
  Specialty('أنف وأذن وحنجرة', Icons.hearing_outlined),
];

const doctors = <Doctor>[
  Doctor('د/ أسامة غطاس', 'ذكورة وعقم'),
  Doctor('د/ عارف الرويلي', 'جراحات سمنة'),
  Doctor('د/ طراد القاضي', 'طب العيون'),
  Doctor('د/ أحمد عبد البارى', 'مسالك بولية'),
  Doctor('د/ علاء بلبع', 'علاج طبيعي وتأهيل'),
  Doctor('د/ احمد عادل', 'ذكورة وعقم'),
  Doctor('د/ ميرفت شتا', 'علاج طبيعي وتأهيل'),
  Doctor('د/ ايمان الجندي', 'نساء وتوليد'),
  Doctor('د/ حسن جعفر', 'نساء وتوليد'),
  Doctor('د/ كريم صبري', 'جراحات سمنة'),
  Doctor('د/ خالد سعيد', 'قلب أوعية دموية'),
  Doctor('د/ محمود سعد', 'قلب أوعية دموية'),
  Doctor('د/ أحمد الخطيب', 'علاج الأورام'),
  Doctor('د/ أحمد فايز', 'طب العيون'),
  Doctor('د/ سامح جلال', 'طب العيون'),
  Doctor('د/ احمد بشير', 'صدر وجهاز تنفسي'),
  Doctor('د/ يامن صفوت', 'عظام'),
  Doctor('د/ فريد الحفناوى', 'مخ واعصاب'),
  Doctor('أ.د/ دعاء صلاح الدين محمود', 'نساء وتوليد'),
  Doctor('د/ محمد الشامخ', 'جراحات تجميل'),
];

const latestVideos = <MediaItem>[
  MediaItem('متى تحتاج إلى حقن شبكية العين؟ وكيف يُجرى الحقن؟', 'ميديكازون'),
  MediaItem('تكلفة عملية استئصال الرحم بالمنظار في مصر 2026', 'ميديكازون'),
  MediaItem('ما أسباب مرض السرطان؟ د. أحمد الخطيب يوضح', 'د/ أحمد الخطيب · علاج الأورام'),
  MediaItem('ماذا يعني مصطلح "كهرباء القلب"؟ وهل اضطرابها أمرًا خطير؟', 'محمود سعد · قلب أوعية دموية'),
];

const programs = <MediaItem>[
  MediaItem('انزل الملعب مع د/ أحمد راغب', 'أ.د/ أحمد راغب · ذكورة وعقم', kind: MediaKind.program),
  MediaItem('المنطقة X مع د/ميرفت شتا', 'د/ ميرفت شتا · علاج طبيعي وتأهيل', kind: MediaKind.program),
  MediaItem('راحة بدون جراحة مع د/ ممدوح الشال', 'د/ ممدوح الشال · علاج الآلام', kind: MediaKind.program),
  MediaItem('الحكاية وما فيها مع د/ أحمد سامي', 'د/ أحمد سامي · جراحات عامة', kind: MediaKind.program),
  MediaItem('دكتور الأخبار الحلوة مع د/ محمد حسني علي', 'د/ محمد حسني علي · نساء وتوليد', kind: MediaKind.program),
  MediaItem('عيادة دكتور ربيع مع د/ محمد ربيع', 'د/ محمد ربيع · عظام', kind: MediaKind.program),
];

const podcastEpisodes = <MediaItem>[
  MediaItem('دوالي الخصية| الأعراض والأسباب وطرق العلاج', 'د/ احمد عادل · ذكورة وعقم', kind: MediaKind.podcast),
  MediaItem('ما هي الأورام الليفية؟ وهل تؤثر على فرص الحمل الإنجاب؟', 'أ.د/دعاء صلاح الدين محمود · نساء وتوليد', kind: MediaKind.podcast),
  MediaItem('تأثير الأدوية على عضلة القلب| هل أدوية السكر والتخسيس تؤثر في صحة القلب؟', 'د/ خالد سعيد · قلب أوعية دموية', kind: MediaKind.podcast),
  MediaItem('حساسية الجيوب الأنفية... هل يمكن التخلص منها نهائيًا؟!', 'د/ محمد فوزي · أنف وأذن وحنجرة', kind: MediaKind.podcast),
];

const mostWatched = <MediaItem>[
  MediaItem('الحقيقة الكاملة عن دواء الحفاظ على الخصوبة في أثناء العلاج الكيماوي', 'د/ ايمان الجندي · 581 مشاهدة', kind: MediaKind.podcast),
  MediaItem('مستقبل طب القلب مع الذكاء الاصطناعي', 'د/ محمود سعد · 580 مشاهدة', kind: MediaKind.podcast),
  MediaItem('كل ما تريد معرفته عن اضطرابات القلب', 'د/ محمود سعد · 575 مشاهدة', kind: MediaKind.podcast),
  MediaItem('عظام الأطفال تحت المجهر', 'د/ يامن صفوت · 553 مشاهدة', kind: MediaKind.podcast),
];

const faqs = <FaqItem>[
  FaqItem('هل يمكن الزواج بعد عملية القلب المفتوح؟',
      'عزيزي الرجل، عزيزتي المرأة، يمكنكما الزواج وممارسة العلاقة الزوجية والإنجاب بصورة طبيعية بعد عملية القلب المفتوح.'),
  FaqItem('كيف تعالج الضغط النفسي؟',
      'المواجهة هي الحل، واجه سبب الضغط النفسي وتعرف على المشكلة واسعى لحلها وإن كان تدريجياً، وإن لم تستطع، فاستعن بمتخصص نفسي كي يعينك على حلها.'),
  FaqItem('ما أعراض تضخم البروستاتا؟',
      'يعاني مريض تضخم البروستاتا من كثرة التبول ليلاً والتدفق الضعيف أو المتقطع للبول وعدم القدرة على التفريغ الكامل للمثانة، وتسرب البول لاإرادياً في بعض الحالات المتقدمة.'),
  FaqItem('متي تكون عملية اللوزتين ضرورية؟',
      'تصبح عملية اللوزتين ضرورية في حالة إصابتها بالالتهابات المتكررة أو في حالة تضخمها إلى حد غلق مجرى التنفس وانقطاع النفس في أثناء النوم.'),
];
