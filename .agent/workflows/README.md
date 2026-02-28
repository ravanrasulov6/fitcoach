---
description: 
---

# Agent Workflows

Bu qovluq (.agent/workflows) layihədə agentin (assistant) təkrar icra etdiyi iş axınlarını (workflow) saxlayır.

Məqsəd:
- Proyektə qoşulan istənilən agentin eyni standartla işləməsi
- Kurulum, feature əlavə etmə, yoxlamalar və s. prosesləri sənədləşdirmək
- Komanda daxilində “1 mənbə həqiqət” yaratmaq

---

## Struktur Qaydaları

Hər workflow `.md` faylı aşağıdakı formatı izləməlidir:

1) **YAML Frontmatter**
Faylın ən üstündə `description` olmalıdır.

Nümunə:
---
description: Proje kurulum adımları
---

2) **Addım-addım Təlimat**
- Sıralı və konkret addımlar
- Lazım olan terminal komandaları
- Nəticə (expected output) və troubleshooting

---

## Ümumi Qaydalar

- Stack: Flutter + Supabase
- Kod standartları: feature-based struktur (modular yanaşma)
- UI/UX: premium, light theme, glassmorphism elementlər; consistency vacibdir
- Hər workflow “copy/paste” ediləcək qədər aydın olmalıdır

---

## Mövcud Workflow-lar

- `setup.md` — development environment qurulumu və ilkin yoxlamalar

Gələcəkdə əlavə oluna biləcək workflow nümunələri:
- `feature.md` — yeni modul/feature scaffold
- `database.md` — Supabase schema / migration qaydaları
- `release.md` — build & release prosesi