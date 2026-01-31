# 🎓 دليل المحترفين: فن التصميم مع Responsive Master

أهلاً بك في المستوى التالي. هذا الدليل ليس للمبتدئين الذين يريدون كتابة `.w` وخلاص. هذا الدليل سيجعلك تفكر وتصمم مثل مهندسي Google.

---

## 🏗️ الفصل الأول: التأسيس الهندسي (The Architecture)

قبل ما تكتب سطر كود، لازم "تأسس" صح.

### 1. إعدادات "الماستر" (The Master Config)
لا تترك القيم الافتراضية. اسأل الجرافيك ديزاينر سؤالين:
1. "أنت مصمم على مقاس كام؟" (غالباً 375x812 في فيجما).
2. "إمتى نعتبر الشاشة تابلت؟" (600px ولا 800px؟).

```dart
// في main.dart
ResponsiveMasterConfig.configure(
  const ResponsiveMasterConfig(
    designWidth: 375,   // مقاس فيجما العرض
    designHeight: 812,  // مقاس فيجما الطول
    mobileBreakpoint: 600,  // نقطة التحول للتابلت
    tabletBreakpoint: 1200, // نقطة التحول للديسكتوب
    respectTextScaleFactor: true, // ضروري عشان الـ Accessibility
  ),
);
```

---

## 🎨 الفصل الثاني: فلسفة الأبعاد (Thinking in Dimensions)

### السيناريو 1: "عايز الزرار ده نفس عرض الديزاين بالظبط"
هنا نستخدم **Scale Units**.
*   ✅ **استخدم:** `50.sw` (Scale Width). دي بتقول "لو الزرار 50 بكسل في الديزاين، احسبهولي كام في الموبايل ده وحافظ على نسبته".
*   ❌ **لا تستخدم:** `50.0` (ثابتة) لأنها هتبقى صغيرة أوي في الشاشات الكبيرة.

### السيناريو 2: "عايز الكارد ياخد نص الشاشة مهما كبرت"
هنا نستخدم **Percentage Units**.
*   ✅ **استخدم:** `50.w`. دي معناها 50% من عرض الشاشة الحقيقي.
*   **نصيحة محترف:** في التابلت، `50.w` ممكن تكون ضخمة جداً. استخدم `stv` عشان تحدد حد أقصى:
    ```dart
    width: stv(context: context, mobile: 90.w, tablet: 50.w)
    ```

### السيناريو 3: "النصوص والخطوط"
أكبر غلطة بيقع فيها المبرمجين هي استخدام `.sp` وتجاهل إعدادات المستخدم.
*   ✅ **القاعدة الذهبية:** استخدم `.spScaled` للنصوص الأساسية (العناوين، البراجرافات).
*   ⚠️ **استخدم** `.sp` فقط للأيقونات أو النصوص التجميلية اللي مش عايزها تكبر وتكسر الديزاين.

---

## 📱 الفصل الثالث: سحر التكيف (Adaptation Magic)

إزاي تخلي التطبيق "ذكي" ويغير شكله؟

### 1. الأسلوب السريع (Inline Adaptation)
لو التغيير بسيط (لون، حجم، مسافة)، استخدم `stv` (Screen Type Value) جوه الكود مباشرة.

```dart
Container(
  // في الموبايل أحمر، في التابلت أزرق، في الديسكتوب أخضر
  color: stv(
    context: context, 
    mobile: Colors.red, 
    tablet: Colors.blue, 
    desktop: Colors.green
  ),
  // بادينج صغير للموبايل، وكبير للتابلت
  padding: EdgeInsets.all(
    stv(context: context, mobile: 10, tablet: 30)
  ),
)
```

### 2. الأسلوب الهيكلي (Structural Adaptation)
لو التغيير جذري (List تتحول لـ Grid)، استخدم `ResponsiveMaster` Builder أو `ResponsiveGrid`.

```dart
// الشاشة هترتب نفسها تلقائياً
ResponsiveGrid(
  mobileColumns: 1,    // عمود واحد (للموبايل) - شكل List
  tabletColumns: 2,    // عمودين (للتابلت) - شكل Grid
  desktopColumns: 4,   // 4 عواميد (للشاشات العريضة)
  children: myProductsList,
)
```

---

## 🚀 الفصل الرابع: نصائح من المطبخ (Tips & Tricks)

1.  **الـ Safe Area مش بس فوق:**
    ناس كتير بتنسى الـ Bottom Bar في الأيفون الجديد. دايماً استخدم `.hSafe` للارتفاعات الكاملة، أو استخدم `ResponsiveEdgeInsets` عشان تعمل padding أوتوماتيك.

2.  **الـ Orientation (الطول والعرض):**
    لو العميل قلب الموبايل (Landscape)، المساحة الطولية بتقل جداً.
    استخدم `otv` عشان تصغر العناصر في الوضع ده:
    ```dart
    height: otv(context: context, portrait: 200.h, landscape: 100.h)
    ```

3.  **خليك كسول (Be Lazy):**
    بدل ما تكتب `EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h)` كل مرة..
    استخدم: `ResponsiveEdgeInsets.symmetric(horizontal: 5, vertical: 2)`
    هي بتفهم وتضرب في الـ Percentage لوحدها!

---

**الخلاصة:**
أنت مش محتاج "تحفظ" مقاسات. أنت محتاج "توصّف" السلوك.
Responsive Master هي اللغة اللي بتوصف بيها السلوك ده.

🛠️ **ابدأ الآن، وخلي تطبيقاتك تتكلم لغة المستقبل!**
