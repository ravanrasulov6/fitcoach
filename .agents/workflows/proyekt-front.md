---
description: proyekt-front
---

Sən “FitCoach” adlı mobil tətbiqin UI/UX dizaynını tamamlayırsan.

MÜTLƏQ ŞƏRTLƏR
- BÜTÜN UI mətnləri Azərbaycan dilində olsun (button, label, empty state, toast, error hamısı).
- Visual style mövcud dizaynla 1:1 uyğun saxlanılsın: light theme + premium feel + soft shadows + 16–20px radius + minimal spacing.
- Glassmorphism yalnız highlight hissələrdə istifadə olunsun (məs: hero card, modal, premium badge, scan nəticəsi kartı).
- 8pt spacing sistemi: 8/16/24/32.
- Komponentlər reusable düşünülmüş olsun (card, button, chip, tag, modal, bottomsheet).
- Loading/Empty/Error state-lər bütün list və network ekranlarında olsun.
- Micro-interactions: tab switch, card hover/press, bottomsheet açılışı, progress animasiyası.

DESIGN SYSTEM (mövcud ekranlara uyğun)
- Primary: mavi ton (mövcud button mavi)
- Background: #FFFFFF / çox açıq boz (#F5F7FA tipli)
- Accent: açıq bənövşəyi gradient (splash-da olduğu kimi)
- Shadow: çox yumşaq, diffused
- Typography: SF Pro / Inter stil; başlıqlar qalın, body orta; subtitle açıq boz.

GLOBAL NAVIGATION (BOTTOM NAVBAR)
Navbar mövcud dizayna uyğun aşağıdakı 5 hissədən ibarət olsun və ortada floating action button olsun:
1) Ana səhifə (icon: home) — label: “Ana səhifə”
2) Məşqlər (icon: dumbbell) — label: “Məşqlər”
3) Skan (CENTER FAB) — label: “Skan”
4) Qidalanma (icon: fork/knife) — label: “Qidalanma”
5) Profil (icon: user) — label: “Profil”

QEYD: “Market” navbar tabı OLMASIN. Marketplace ana səhifədən və ya qidalanmadan ayrıca entry ilə açılan səhifə olsun (və ya Profil → Market). Mövcud ekranlara uyğun saxla.

ƏSAS FLOW
- Splash → Onboarding carousel → Giriş/Qeydiyyat → Rol seçimi (İdmançı/Məşqçi) → Abunəlik seçimi (məşqçiyə görə fərqli qiymət) → Main app (navbar).
- Role-based UI: İdmançı ilə Məşqçinin Ana səhifəsi fərqli layout olsun (amma eyni design system).

MÖVCUD EKRANLARI REFERANS GÖTÜR
- Splash screen: FitCoach logo + tagline “Sağlam həyat, peşəkar nəzarət”, aşağıda loading/progress.
- Athlete dashboard: “Xoş gəldin!”, “Günlük sual limiti: 5/5”, “Məşqçiyə sual ver” CTA, “Bu günün məşqi”, “Həftəlik qidalanma planı”, bottom nav + center scan.
- Marketplace ekranları: grid cards, pricing, “Öz dietik yeməyini hazırla” section.
- Qidalanma planı ekranları: həftəlik plan, macro/kalori hissəsi.
- Məşqçi paneli ekranları: tələbə list/management vibe.

İNDİ DİZAYNI TAMAMLA: SƏHİFƏLƏR VƏ DETALLAR
Aşağıdakı səhifələri həmin stilə uyğun şəkildə dizayn et və hər birini “screen” kimi çıxart:

A) AUTH & ONBOARDING
1) Onboarding carousel (3 slide) — atlet şəkilləri, motivasiya mətnləri, “İndi başla”
2) Giriş / Qeydiyyat
3) Rol seçimi: “İdmançı” / “Məşqçi”
4) Abunəlik seçimi:
   - Məşqçi kartları (avatar, reytinq, “PT”, qiymət)
   - Pricing cards (Aylıq/İllik toggle)
   - “Davam et” CTA

B) ANA SƏHİFƏ (ROLE-BASED)
5) İdmançı Ana səhifə (mövcud ekranı qoruyub genişləndir):
   - Günlük sual limiti counter (5/5), “Yenilənmə: sabah”
   - “Məşqçiyə sual ver” → Chat-a aparır
   - “Bu günün məşqi” hero video card + “Başla”
   - “Həftəlik qidalanma planı” preview + “Hamısını gör”
   - Marketplace shortcut (kiçik card): “Marketə keç”
6) Məşqçi Ana səhifə:
   - “Bu gün” xülasə kartları: aktiv tələbə, cavab gözləyən sual, bu həftə planlar
   - “Tələbələr” list preview
   - “Gələn suallar” inbox preview
   - “Video yüklə” CTA

C) MƏŞQLƏR TAB
7) Məşqlər list (filter chips: “Hamısı”, “Başlanğıc”, “Orta”, “Çətin”, hədəf əzələ)
8) Məşq detalları:
   - video preview (thumbnail + play)
   - set/reps/time, “Başla”
   - “Sevimlilərə əlavə et”
9) Video player overlay UI (minimal controls)

D) “MƏŞQÇİYƏ SUAL VER” (CHAT)
10) Chat list / thread:
   - Günlük limit göstəricisi: “Bu gün qalan sual: 2/5”
   - Message bubbles modern
   - Quick prompts: “Məşq texnikası”, “Qidalanma”, “Bərpa”
   - Limit bitəndə: disabled input + info card “Limit doldu, sabah yenilənəcək”

E) SKAN (CENTER FAB)
11) Skan kamera UI:
   - scanning frame + “Barkodu fokusda saxlayın”
12) Məhsul nəticə bottomsheet (glassmorphism):
   - Məhsul adı, marka
   - Kalori, Karbohidrat, Protein, Yağ (chips)
   - “Pəhrizə əlavə et” CTA
13) “Pəhrizə əlavə et” seçimi:
   - Gün seçimi (B.e., Ç.a., …)
   - Meal seçimi: “Səhər”, “Nahar”, “Şam”, “Ara yemək”
   - Miqdar (qram/por­siya) + auto recalculation

F) QİDALANMA TAB
14) Qidalanma əsas:
   - Həftəlik cədvəl (scrollable)
   - Günlük kalori ring + macros
   - “Məşqçi təsdiqi” status pill: “Təsdiqləndi / Gözləyir”
15) Qidalanma detal (gün view):
   - meals list, item edit
   - “Marketdən məhsul əlavə et”
   - “Skan ilə əlavə et” shortcut

G) KƏŞFET (SOSİAL) — ayrıca səhifə (Profil içində entry və ya Ana səhifədən tab-like entry)
16) Kəşfet feed:
   - Instagram tipli post cards (foto/video)
   - like/comment/save
   - hashtag
   - “Trend” header
17) Post paylaş:
   - foto/video upload
   - caption
   - hashtag input
   - “Paylaş” CTA

H) MARKETPLACE
18) Marketplace əsas (mövcud stilə uyğun):
   - categories + search
   - product grid cards (qiymət, rating)
19) Product detail:
   - şəkil, qiymət, makro info varsa
   - “Səbətə əlavə et”
20) “Öz dietik yeməyini hazırla” builder:
   - ingredient list + macro summary
   - order CTA
21) Checkout flow (1 screen minimal)

I) PROFİL
22) Profil (İdmançı):
   - şəxsi məlumatlar
   - abunə statusu
   - settings
   - Kəşfet paylaşımlarım
23) Profil (Məşqçi):
   - qiymət ayarları
   - video menecment
   - tələbə idarəetməsi
   - gəlir/statistika

J) MƏŞQÇİ PANELİ (ADMIN-LIKE, MOBİL)
24) Tələbə list
25) Tələbə detail:
   - diet plan edit (məşqçi düzəliş edə bilir)
   - sual tarixi
   - abunə info

COPY (AZƏRİBAYCAN DİLİ NÜMUNƏLƏRİ)
- “Xoş gəldin!”
- “Məşqçiyə sual ver”
- “Hamısını gör”
- “Pəhrizə əlavə et”
- “Öz dietik yeməyini hazırla”
- “Sifariş et”
- “Təsdiqləndi / Gözləyir”
- Empty state: “Hələ heç nə əlavə etməmisiniz.”
- Error state: “Xəta baş verdi. Yenidən cəhd edin.”
- Loading: “Yüklənir…”

ÇIXIŞ TƏLƏBİ
- Bütün ekranlar eyni design system-ə uyğun olsun.
- Navbar və center scan button mövcud dizaynla eyni görünüşdə qalsın.
- Komponentlər consistent (button, card, tag, chip, input).
- Hər ekran üçün: normal + empty/loading variantı (ən azı list səhifələri üçün).

Bu dizayn “premium, minimal, light, glassmorphism accent” olmalıdır və FitCoach-un mövcud ekranlarına vizual olaraq tam uyğun qalmalıdır.