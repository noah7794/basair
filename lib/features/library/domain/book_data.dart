import 'models/book.dart';

/// بيانات تجريبية للكتب في مكتبة بصائر.
///
/// ملاحظة:
/// هذه البيانات ثابتة حاليًا للتجربة.
/// يمكن لاحقًا نقلها إلى قاعدة بيانات ليضيف مدير المحتوى الكتب ويديرها.
const List<Book> initialBooks = [
  // ─────────────── كتب الحديث النبوي ───────────────

  Book(
    id: 'book_riyad_as_saliheen',
    title: 'رياض الصالحين',
    authorId: 'imam_an_nawawi',
    authorName: 'الإمام النووي',
    categoryId: 'hadith',
    categoryName: 'الحديث النبوي',
    coverImage: '',
    description: 'كتاب يجمع أحاديث نبوية في أبواب متنوعة من الدين والأخلاق.',
    fullDescription: 'رياض الصالحين من الكتب المشهورة للإمام النووي، '
        'ويضم أبوابًا في العبادات والآداب والأخلاق والترغيب والترهيب.',
    authorDeathDate: '676 هـ',
    isFeatured: true,
  ),

  Book(
    id: 'book_al_adhkar',
    title: 'الأذكار',
    authorId: 'imam_an_nawawi',
    authorName: 'الإمام النووي',
    categoryId: 'ethics',
    categoryName: 'التزكية والأخلاق',
    coverImage: '',
    description: 'كتاب في الأذكار والأدعية والآداب الواردة في السنة.',
    fullDescription: 'جمع الإمام النووي في هذا الكتاب أذكارًا وأدعيةً '
        'وأبوابًا متنوعة تتعلق بحياة المسلم اليومية.',
    authorDeathDate: '676 هـ',
  ),

  // ─────────────── كتب العقيدة ───────────────

  Book(
    id: 'book_al_aqidah_al_wasitiyyah',
    title: 'العقيدة الواسطية',
    authorId: 'ibn_taymiyyah',
    authorName: 'ابن تيمية',
    categoryId: 'aqeedah',
    categoryName: 'العقيدة',
    coverImage: '',
    description: 'رسالة مختصرة في مسائل الاعتقاد.',
    fullDescription: 'رسالة لابن تيمية تتناول أصولًا من مسائل الاعتقاد '
        'وتعرض موضوعات تتعلق بأسماء الله وصفاته والإيمان.',
    isFeatured: true,
  ),

  // ─────────────── كتب التفسير وعلوم القرآن ───────────────

  Book(
    id: 'book_tafsir_ibn_kathir',
    title: 'تفسير القرآن العظيم',
    authorId: 'ibn_kathir',
    authorName: 'ابن كثير',
    categoryId: 'tafsir',
    categoryName: 'التفسير وعلوم القرآن',
    coverImage: '',
    description: 'كتاب في تفسير آيات القرآن الكريم.',
    fullDescription: 'تفسير مشهور للإمام ابن كثير، يعتمد على تفسير القرآن '
        'بالقرآن والاستفادة من السنة النبوية وآثار السلف.',
    authorDeathDate: '774 هـ',
    isFeatured: true,
  ),

  // ─────────────── كتب متنوعة ───────────────

  Book(
    id: 'book_madarij_as_salikin',
    title: 'مدارج السالكين',
    authorId: 'ibn_al_qayyim',
    authorName: 'ابن القيم',
    categoryId: 'ethics',
    categoryName: 'التزكية والأخلاق',
    coverImage: '',
    description: 'كتاب يتناول منازل السائرين إلى الله ومعاني التزكية.',
    fullDescription: 'من كتب ابن القيم التي تتناول موضوعات السلوك والتزكية '
        'ومقامات العبودية ومعاني منازل السائرين.',
    authorDeathDate: '751 هـ',
  ),
  // ─────────────── كتاب الداء والدواء ───────────────

  Book(
    id: 'book_al_daa_wad_dawaa',
    title: 'الداء والدواء',
    authorId: 'ibn_al_qayyim',
    authorName: 'ابن القيم',
    categoryId: 'ethics',
    categoryName: 'التزكية والأخلاق',
    coverImage: '',
    description: 'كتاب لابن القيم يتناول أمراض القلوب وأسبابها وطرق علاجها.',
    fullDescription: 'الداء والدواء من كتب ابن القيم التي تتناول أمراض القلوب '
        'وأسبابها وآثار الذنوب ووسائل العلاج والتزكية.',
    authorDeathDate: '751 هـ',
    isFeatured: true,
  ),
];
