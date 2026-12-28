
dart
import 'package:flutter/material.dart';

void main() => runApp(const RussianAcademyApp());

class RussianAcademyApp extends StatefulWidget {
  const RussianAcademyApp({super.key});
  @override
  State<RussianAcademyApp> createState() => _RussianAcademyAppState();
}

class _RussianAcademyAppState extends State<RussianAcademyApp> {
  int _themeIndex = 0;
  double _textScale = 1.0;

  final List<ThemeData> _themes = [
    ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFFFFAFA),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFF48FB1),
        primary: const Color(0xFFD87A96),
        secondary: const Color(0xFFD4A373),
        surface: Colors.white,
      ),
    ),
    ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFFAF6F0),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF8D6E63),
        primary: const Color(0xFF5D4037),
        secondary: const Color(0xFFD4A373),
        surface: Colors.white,
      ),
    ),
    ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: const Color(0xFF1C191C),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFF48FB1),
        secondary: Color(0xFFE6B8A2),
        surface: Color(0xFF282328),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أكاديمية اللغة الروسية',
      theme: _themes[_themeIndex],
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(_textScale)),
        child: child!,
      ),
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: MainShell(
          onChangeTheme: () => setState(() => _themeIndex = (_themeIndex + 1) % _themes.length),
          onScaleChanged: (v) => setState(() => _textScale = v),
          currentScale: _textScale,
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final VoidCallback onChangeTheme;
  final Function(double) onScaleChanged;
  final double currentScale;
  const MainShell({super.key, required this.onChangeTheme, required this.onScaleChanged, required this.currentScale});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final screens = [
      HomeTab(onChangeTheme: widget.onChangeTheme),
      const VocabularyTab(),
      const StoriesTab(),
      SettingsTab(onChangeTheme: widget.onChangeTheme, onScaleChanged: widget.onScaleChanged, currentScale: widget.currentScale),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_tabIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        backgroundColor: colors.surface,
        indicatorColor: colors.primary.withOpacity(0.18),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'تعلّم'),
          NavigationDestination(icon: Icon(Icons.image_search_outlined), selectedIcon: Icon(Icons.image_search), label: 'المفردات'),
          NavigationDestination(icon: Icon(Icons.auto_stories_outlined), selectedIcon: Icon(Icons.auto_stories), label: 'القصص'),
          NavigationDestination(icon: Icon(Icons.tune_outlined), selectedIcon: Icon(Icons.tune), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  final VoidCallback onChangeTheme;
  const HomeTab({super.key, required this.onChangeTheme});
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String nativeLang = 'العربية';
  String targetLang = 'الروسية 🇷🇺';
  String level = 'A1 - مبتدئ';
  double progress = 0.25;
  int quickWordIdx = 0;

  final List<Map<String, String>> quickWords = [
    {'ru': 'Привет', 'ar': 'مرحبًا', 'pron': 'بريفيت'},
    {'ru': 'Спасибо', 'ar': 'شكرًا', 'pron': 'سباسيبا'},
    {'ru': 'Как дела?', 'ar': 'كيف حالك؟', 'pron': 'كاك ديلا؟'},
    {'ru': 'Я люблю учиться', 'ar': 'أنا أحب التعلم', 'pron': 'يا ليوبليو أوتشيتسا'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tip = quickWords[quickWordIdx];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('تعلّم الروسية ببساطة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(icon: Icon(Icons.palette_outlined, color: colors.primary), onPressed: widget.onChangeTheme),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: colors.secondary.withOpacity(0.45)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DropdownButton<String>(
                      value: nativeLang,
                      underline: const SizedBox(),
                      items: ['العربية', 'الإنجليزية', 'الفرنسية'].map((e) => DropdownMenuItem(value: e, child: Text('لغتي: $e', style: const TextStyle(fontWeight: FontWeight.bold)))).toList(),
                      onChanged: (v) => setState(() => nativeLang = v!),
                    ),
                    Icon(Icons.arrow_back, color: colors.primary),
                    DropdownButton<String>(
                      value: targetLang,
                      underline: const SizedBox(),
                      items: ['الروسية 🇷🇺', 'الإنجليزية 🇬🇧', 'الإسبانية 🇪🇸'].map((e) => DropdownMenuItem(value: e, child: Text('أتعلم: $e', style: const TextStyle(fontWeight: FontWeight.bold)))).toList(),
                      onChanged: (v) => setState(() => targetLang = v!),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('المستوى العالمي (CEFR):', style: TextStyle(fontWeight: FontWeight.bold)),
                    DropdownButton<String>(
                      value: level,
                      underline: const SizedBox(),
                      items: ['A1 - مبتدئ', 'A2 - أساسي', 'B1 - متوسط', 'B2 - فوق المتوسط', 'C1 - متقدم', 'C2 - محترف'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontWeight: FontWeight.bold)))).toList(),
                      onChanged: (v) => setState(() => level = v!),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(value: progress, minHeight: 8, backgroundColor: colors.secondary.withOpacity(0.2), color: colors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => setState(() => quickWordIdx = (quickWordIdx + 1) % quickWords.length),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.secondary),
              ),
              child: Column(
                children: [
                  Text('${tip['ru']}  =  ${tip['ar']} (${tip['pron']})', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: colors.primary)),
                  const SizedBox(height: 4),
                  Text('اضغط لتعلّم كلمة جديدة ✨', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('أقسام التعلم والتدريب (مفتوحة 100% بدون مفاتيح)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _card(colors, Icons.draw_outlined, '1. الحروف الروسية والكتابة بالرسم', 'تعلّم الحروف وارسمها بإصبعك', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LettersPage()))),
          const SizedBox(height: 10),
          _card(colors, Icons.ondemand_video_rounded, '2. الفيديوهات الرسومية + شرح القواعد', 'مشاهد لطيفة + شرح القواعد و Tips & Tricks', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPage()))),
          const SizedBox(height: 10),
          _card(colors, Icons.mic_none_rounded, '3. تصحيح النطق والإملاء الروسى', 'تدرّب على الكتابة والنطق مع التصحيح الفوري', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpellingPage()))),
          const SizedBox(height: 10),
          _card(colors, Icons.fitness_center_rounded, '4. مركز التدريبات الشامل والفلاش كارد', 'أكمل • توصيل • استماع • اختر • فلاش كارد', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TrainingPage()))),
        ],
      ),
    );
  }

  Widget _card(ColorScheme colors, IconData icon, String title, String sub, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
يُرجى استخدام الرمز البرمجي بحذر.
onTap: onTap,
child: Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: colors.secondary.withOpacity(0.45))),
child: Row(
children: [
CircleAvatar(radius: 24, backgroundColor: colors.primary.withOpacity(0.12), child: Icon(icon, color: colors.primary)),
const SizedBox(width: 14),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
],
),
),
Icon(Icons.chevron_left, color: colors.primary),
],
),
),
);
}
}
class VocabularyTab extends StatefulWidget {
const VocabularyTab({super.key});
@override
State createState() => _VocabularyTabState();
}
class _VocabularyTabState extends State {
final List<Map<String, dynamic>> items = [
{'w': 'Яблоко (يابلَكا)', 'm': 'تفاحة', 'i': '🍎', 'l': 'A1', 's': true},
{'w': 'Вода (فَدا)', 'm': 'ماء', 'i': '💧', 'l': 'A1', 's': false},
{'w': 'Семья (سيميا)', 'm': 'عائلة', 'i': '👨‍👩‍👧', 'l': 'A1', 's': true},
{'w': 'Книга (كنيغا)', 'm': 'كتاب', 'i': '📖', 'l': 'A1', 's': false},
{'w': 'Как тебя зовут?', 'm': 'ما اسمك؟', 'i': '👋', 'l': 'A1', 's': true},
];
@override
Widget build(BuildContext context) {
final colors = Theme.of(context).colorScheme;
return ListView.builder(
padding: const EdgeInsets.all(18),
itemCount: items.length + 1,
itemBuilder: (c, idx) {
if (idx == 0) return const Padding(padding: EdgeInsets.only(bottom: 12), child: Text('أشهر المفردات والجمل بالصور', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)));
final it = items[idx - 1];
return Container(
margin: const EdgeInsets.only(bottom: 10),
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: colors.secondary.withOpacity(0.4))),
child: Row(
children: [
Text(it['i'], style: const TextStyle(fontSize: 34)),
const SizedBox(width: 14),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(it['w'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
Text('${it['m']}  ·  مستوى ${it['l']}', style: TextStyle(color: Colors.grey.shade600)),
],
),
),
IconButton(
icon: Icon(it['s'] ? Icons.check_circle : Icons.check_circle_outline, color: it['s'] ? colors.primary : Colors.grey),
onPressed: () => setState(() => it['s'] = !it['s']),
),
],
),
);
},
);
}
}
class StoriesTab extends StatefulWidget {
const StoriesTab({super.key});
@override
State createState() => _StoriesTabState();
}
class _StoriesTabState extends State {
bool show = false;
@override
Widget build(BuildContext context) {
final colors = Theme.of(context).colorScheme;
return SingleChildScrollView(
padding: const EdgeInsets.all(18),
child: Container(
padding: const EdgeInsets.all(18),
decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: colors.secondary.withOpacity(0.45))),
child: Column(
children: [
const Text('🏡☀️🐱', style: TextStyle(fontSize: 56)),
const SizedBox(height: 12),
const Text('Маленькая кошка спит у окна.', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
Text('النطق: مالينكايا كوشكا سبيت أو أكنا', style: TextStyle(fontSize: 12, color: colors.secondary)),
const Text('الترجمة: تنام قطة صغيرة عند النافذة.'),
const SizedBox(height: 16),
ElevatedButton.icon(
style: ElevatedButton.styleFrom(backgroundColor: colors.primary, foregroundColor: Colors.white),
onPressed: () => setState(() => show = !show),
icon: const Icon(Icons.auto_awesome),
label: Text(show ? 'إخفاء الشرح' : 'اشرح القصة وتركيب الجملة والقواعد'),
),
if (show) const Padding(
padding: EdgeInsets.only(top: 14),
child: Text('1. الصفة (Маленькая) مؤنثة لتطابق (кошка).\n💡 Tip للروسية: الكلمات المؤنثة تنتهي غالبًا بـ (а) أو (я)، والصفات تتبعها بنفس النهاية!', style: TextStyle(height: 1.6)),
),
],
),
),
);
}
}
class SettingsTab extends StatefulWidget {
final VoidCallback onChangeTheme;
final Function(double) onScaleChanged;
final double currentScale;
const SettingsTab({super.key, required this.onChangeTheme, required this.onScaleChanged, required this.currentScale});
@override
State createState() => _SettingsTabState();
}
class _SettingsTabState extends State {
bool offlineRu = true;
@override
Widget build(BuildContext context) {
final colors = Theme.of(context).colorScheme;
return ListView(
padding: const EdgeInsets.all(18),
children: [
const Text('الإعدادات وتنزيل اللغات', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
const SizedBox(height: 14),
ListTile(
tileColor: colors.surface,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
title: const Text('تغيير الألوان المريحة للنظر', style: TextStyle(fontWeight: FontWeight.bold)),
trailing: ElevatedButton(onPressed: widget.onChangeTheme, child: const Text('تبديل اللون')),
),
const SizedBox(height: 14),
Text('حجم الخط: ${(widget.currentScale * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold)),
Slider(value: widget.currentScale, min: 0.85, max: 1.35, activeColor: colors.primary, onChanged: widget.onScaleChanged),
SwitchListTile(
title: const Text('اللغة الروسية (Русский) 🇷🇺'),
subtitle: Text(offlineRu ? 'محمّلة وتعمل بدون إنترنت' : 'اضغط للتنزيل'),
value: offlineRu,
onChanged: (v) => setState(() => offlineRu = v),
),
],
);
}
}
class LettersPage extends StatefulWidget {
const LettersPage({super.key});
@override
State createState() => _LettersPageState();
}
class _LettersPageState extends State {
final List<Offset?> pts = [];
String sel = 'Б';
final map = {'Б': 'حرف (ب)', 'Д': 'حرف (د)', 'Ж': 'حرف (ج)', 'Ф': 'حرف (ف)', 'Я': 'حرف (يا - أنا)'};
@override
Widget build(BuildContext context) {
final colors = Theme.of(context).colorScheme;
return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
appBar: AppBar(title: const Text('الحروف الروسية بالرسم')),
body: Padding(
padding: const EdgeInsets.all(18),
child: Column(
children: [
Wrap(
spacing: 8,
children: map.keys.map((l) => ChoiceChip(label: Text(l, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), selected: sel == l, onSelected: () => setState(() { sel = l; pts.clear(); }))).toList(),
),
const SizedBox(height: 8),
Text(map[sel]!, style: TextStyle(fontWeight: FontWeight.bold, color: colors.primary)),
const SizedBox(height: 12),
Expanded(
child: Container(
width: double.infinity,
decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: colors.secondary, width: 2)),
child: Stack(
children: [
Center(child: Text(sel, style: TextStyle(fontSize: 190, color: colors.primary.withOpacity(0.15)))),
GestureDetector(
onPanUpdate: (d) => setState(() => pts.add(d.localPosition)),
onPanEnd: () => pts.add(null),
child: CustomPaint(painter: _Painter(pts, colors.primary), size: Size.infinite),
),
],
),
),
),
const SizedBox(height: 12),
ElevatedButton.icon(onPressed: () => setState(() => pts.clear()), icon: const Icon(Icons.refresh), label: const Text('مسح وإعادة الرسم')),
],
),
),
),
);
}
}
class _Painter extends CustomPainter {
final List<Offset?> pts;
final Color color;
_Painter(this.pts, this.color);
@override
void paint(Canvas canvas, Size size) {
final p = Paint()..color = color..strokeWidth = 8..strokeCap = StrokeCap.round;
for (int i = 0; i < pts.length - 1; i++) {
if (pts[i] != null && pts[i + 1] != null) canvas.drawLine(pts[i]!, pts[i + 1]!, p);
}
}
@override
bool shouldRepaint(_Painter old) => true;
}
class VideoPage extends StatefulWidget {
const VideoPage({super.key});
@override
State createState() => _VideoPageState();
}
class _VideoPageState extends State {
bool show = false;
@override
Widget build(BuildContext context) {
final colors = Theme.of(context).colorScheme;
return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
appBar: AppBar(title: const Text('فيديو رسومي + قواعد الروسية')),
body: Padding(
padding: const EdgeInsets.all(18),
child: Column(
children: [
Container(
width: double.infinity,
padding: const EdgeInsets.all(22),
decoration: BoxDecoration(color: colors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(24)),
child: const Column(
children: [
Text('👧📖☕', style: TextStyle(fontSize: 64)),
SizedBox(height: 12),
Text('Она читает книгу.', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
Text('هي تقرأ كتابًا.'),
],
),
),
const SizedBox(height: 16),
ElevatedButton(onPressed: () => setState(() => show = !show), child: Text(show ? 'إخفاء الشرح' : 'أكملت الفيديو • اشرح القواعد و Tips')),
if (show) const Padding(padding: EdgeInsets.only(top: 14), child: Text('💡 Tip: كلمة (книга - كتاب) تحولت إلى (книгу) لأنها وقعت مفعولًا به!')),
],
),
),
),
);
}
}
class SpellingPage extends StatefulWidget {
const SpellingPage({super.key});
@override
State createState() => _SpellingPageState();
}
class _SpellingPageState extends State {
final ctrl = TextEditingController();
String res = '';
@override
Widget build(BuildContext context) {
return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
appBar: AppBar(title: const Text('تصحيح النطق والإملاء')),
body: Padding(
padding: const EdgeInsets.all(18),
child: Column(
children: [
const Text('اكتب كلمة (شكرًا - سباسيبا) بالروسية:'),
TextField(controller: ctrl),
const SizedBox(height: 12),
ElevatedButton(
onPressed: () => setState(() => res = ctrl.text.trim().toLowerCase() == 'спасибо' ? '✅ إملاء صحيح: Спасибо' : '❌ خطأ، الصحيح هو: Спасибо'),
child: const Text('تحقق وصحّح'),
),
const SizedBox(height: 10),
Text(res, style: const TextStyle(fontWeight: FontWeight.bold)),
],
),
),
),
);
}
}
class TrainingPage extends StatelessWidget {
const TrainingPage({super.key});
@override
Widget build(BuildContext context) {
final items = ['1. تدريب أكمل الفراغ', '2. تدريب التوصيل بالصور', '3. تدريب الاستماع', '4. تدريب اختر الإجابة', '5. بطاقات الفلاش كارد'];
return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
appBar: AppBar(title: const Text('التدريبات الشاملة')),
body: ListView.builder(
padding: const EdgeInsets.all(18),
itemCount: items.length,
itemBuilder: (c, i) => Card(child: ListTile(title: Text(items[i], style: const TextStyle(fontWeight: FontWeight.bold)), trailing: const Icon(Icons.play_arrow))),
),
),
);
}
}

