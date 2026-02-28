---
description: Proyektin front-end (UI/UX) inkişafı üçün əsas standartlar və komandalar.
---
# Front-end Proyekt Workflow (@[/proyekt-front])

Bu workflow Flutter ilə UI/UX inkişaf etdirilərkən riayət edilməli olan addımları və standartları müəyyən edir.

## Təlimatlar

1. **StitchMCP İnteqrasiyası**:
   Yalnız `StitchMCP`-dəki təsdiqlənmiş ekranları (`2411411267868486234` saylı layihədəki) referans olaraq istifadə et. Dizaynı tətbiq edərkən rənglər, şriftlər və boşluqlara dəqiqliklə riayət et.

2. **Dizayn Sistemi (Design System)**:
   - Rənglər həmişə `AppColors` (`lib/core/theme/app_colors.dart`) faylından götürülməlidir. Heç vaxt birbaşa `Colors.red` kimi sərt kodlama etmə.
   - Text Style-lar `Theme.of(context).textTheme` vasitəsilə (`GoogleFonts.inter` default olaraq) istifadə edilməlidir.

3. **Mobil Uyğunluq (Mobile First - @[/mobile-design])**:
   - Bütün interaktiv elementlər (düymələr, icon butonlar) ən azı `48x48px` toxunma sahəsinə (touch target) sahib olmalıdır.
   - Re-render problemlərindən qaçmaq üçün uzun siyahılarda `SliverList` və ya `ListView.builder` istifadə et (`ScrollView` + təkrarlanan elementlər qadağandır).
   - Mümkün olan hər yerdə `const` konstruktorlar istifadə et.

4. **Təmiz Kod (Clean Code - @[/clean-code])**:
   - Metod adları nə etdiyini aydın izah etməlidir. Çox uzun metodları kiçik widget-lara böl.
   - Hardcoded mətnlərdən qaçın, bütün mətni tərcümələr üçün `AppStrings` (`lib/core/constants/app_strings.dart`) faylına əlavə et.
   - Hər bir fayl bir məqsədə xidmət etməlidir (Single Responsibility).

5. **Xətaların İzlənməsi (Debugging - @[/debugging-strategies])**:
   - Yeni bir fərqli ekran və ya component əlavə etdikdə və ya dəyişdirdikdə mütləq `flutter analyze` çalışdırılmalıdır. Deprecation warning-lər belə həll edilməlidir.
   - Render xətaları olduqda Widget tree-ni izlə və lazımsız padding/margin-ləri təmizlə.

// turbo
6. Analizleri Yoxla: `flutter analyze`
