---
description: proyekt-backend
---

# FitCoach — Backend (Supabase) Sənədi
**Stack:** Supabase (PostgreSQL + Auth + Storage + Realtime)  
**Məqsəd:** FitCoach tətbiqinin rol əsaslı (İdmançı / Məşqçi) backend arxitekturası, cədvəllər, RLS qaydaları və əsas axınları.

---

## 1) Ümumi Məqsəd və Domen Modeli

FitCoach backend aşağıdakı modulları dəstəkləyir:

- **Auth & Roles:** istifadəçilər login olur, rol seçir (student/trainer).
- **Subscriptions:** tələbə müəyyən məşqçiyə abunə olur; hər məşqçinin qiyməti fərqlidir.
- **Daily Question Limit:** tələbənin məşqçiyə gündə max **5 sual** limiti.
- **Workouts (Video library):** hər məşqçi öz video/hərəkət bazasını yükləyir, tələbələr baxır.
- **Diet Plan:** tələbə məhsulu barkodla əlavə edir → həftəlik plan; məşqçi baxıb edit edə bilir.
- **Barcode Products:** məhsul məlumatı (kalori/makro) saxlanılır və planla əlaqələnir.
- **Explore (Kəşfet):** sosial feed, post/like/comment/save.
- **Marketplace:** məhsul siyahısı + “öz dietik yeməyini hazırla” builder + sifariş.

---

## 2) Supabase Project Konfiqurasiyası

### 2.1 Auth Settings
- Email/password (ilk mərhələ üçün).
- Sonradan: Apple/Google login əlavə oluna bilər.
- `auth.users` əsas cədvəldir; əlavə profil məlumatları `public.profiles`-də saxlanılır.

### 2.2 Storage Buckets
- `trainer_videos` — məşqçi videoları
- `post_media` — Explore post media (foto/video)
- `avatars` — profil şəkilləri

**Tövsiyə:** public bucket deyil, RLS + signed URL ilə idarə et.

### 2.3 Realtime
- Chat mesajları (trainer ↔ student)
- Diet plan status (təsdiq/gözləyir)
- Explore likes/comments (opsional)

---

## 3) Cədvəl Strukturu (PostgreSQL)

> Aşağıdakı sxem “v1” üçündür. Sonradan optimizasiya/indeks əlavə olunur.

### 3.1 `profiles`
İstifadəçi profili və rol.

- `id uuid` (PK) — auth.users.id ilə eyni
- `role text` — `student` | `trainer`
- `full_name text`
- `username text` (unikal)
- `avatar_url text`
- `bio text`
- `created_at timestamptz`

**Index:** `username unique`

---

### 3.2 `trainer_plans`
Məşqçinin abunə planları və qiymət.

- `id uuid` (PK)
- `trainer_id uuid` (FK → profiles.id)
- `title text` (məs: “Standart”, “Premium”)
- `price_monthly numeric`
- `price_yearly numeric`
- `is_active boolean`
- `created_at timestamptz`

---

### 3.3 `subscriptions`
Tələbənin məşqçiyə abunəliyi.

- `id uuid` (PK)
- `student_id uuid` (FK → profiles.id)
- `trainer_id uuid` (FK → profiles.id)
- `plan_id uuid` (FK → trainer_plans.id)
- `status text` — `active` | `paused` | `cancelled`
- `start_date date`
- `end_date date` (opsional)
- `created_at timestamptz`

**Constraint:** eyni student-trainer üçün 1 aktiv abunə (partial unique index).

---

### 3.4 `workouts`
Məşqçi tərəfindən yaradılan workout/video.

- `id uuid` (PK)
- `trainer_id uuid` (FK)
- `title text`
- `description text`
- `difficulty text` — `beginner` | `intermediate` | `advanced`
- `duration_sec int`
- `video_path text` (Storage path)
- `thumbnail_path text` (opsional)
- `created_at timestamptz`

**Index:** `(trainer_id, created_at desc)`

---

### 3.5 `chat_threads`
Trainer–student dialoqu (1 thread).

- `id uuid` (PK)
- `trainer_id uuid` (FK)
- `student_id uuid` (FK)
- `created_at timestamptz`

**Constraint:** (trainer_id, student_id) unikaldır.

---

### 3.6 `chat_messages`
Mesajlar.

- `id uuid` (PK)
- `thread_id uuid` (FK → chat_threads.id)
- `sender_id uuid` (FK → profiles.id)
- `message text`
- `type text` — `text` | `image` (opsional)
- `created_at timestamptz`

**Index:** `(thread_id, created_at asc)`

---

### 3.7 `daily_question_usage`
Günlük limit üçün sayğac.

- `id uuid` (PK)
- `student_id uuid` (FK)
- `trainer_id uuid` (FK)
- `day date` (local day)
- `count int` (0..5)
- `updated_at timestamptz`

**Constraint:** (student_id, trainer_id, day) unikaldır.

> Məntiq: tələbə sual göndərəndə transaction/RPC ilə `count < 5` yoxlanır.

---

### 3.8 `products`
Barkod və marketplace məhsul kataloqu.

- `id uuid` (PK)
- `barcode text` (unikal)
- `name text`
- `brand text`
- `calories_per_100g numeric`
- `carbs_per_100g numeric`
- `protein_per_100g numeric`
- `fat_per_100g numeric`
- `source text` — `manual` | `api` (opsional)
- `created_at timestamptz`

**Index:** `barcode unique`, full-text (opsional: name/brand).

---

### 3.9 `diet_week_plans`
Tələbənin həftəlik plan başlığı/statusu.

- `id uuid` (PK)
- `student_id uuid` (FK)
- `trainer_id uuid` (FK)
- `week_start date` (b.e. ilə başlayan həftə)
- `status text` — `draft` | `pending` | `approved`
- `trainer_note text` (opsional)
- `created_at timestamptz`
- `updated_at timestamptz`

**Constraint:** (student_id, week_start) unikaldır.

---

### 3.10 `diet_entries`
Planın daxilində meal entry-lər.

- `id uuid` (PK)
- `week_plan_id uuid` (FK → diet_week_plans.id)
- `day date`
- `meal_type text` — `breakfast` | `lunch` | `dinner` | `snack`
- `product_id uuid` (FK → products.id, opsional)
- `custom_name text` (product yoxdursa)
- `grams numeric`
- `calories numeric`
- `carbs numeric`
- `protein numeric`
- `fat numeric`
- `created_by uuid` (FK → profiles.id)  // student və ya trainer
- `created_at timestamptz`

> Qeyd: calories/macros ya `products` + grams ilə serverdə hesablana bilər, ya da client hesablayıb yazır (tövsiyə: server-side RPC ilə).

---

## 4) Explore (Kəşfet) — Sosial Modul

### 4.1 `posts`
- `id uuid` (PK)
- `author_id uuid` (FK → profiles.id)
- `caption text`
- `media_type text` — `image` | `video`
- `media_path text` (Storage)
- `created_at timestamptz`

**Index:** `(created_at desc)`

### 4.2 `post_likes`
- `post_id uuid` (FK)
- `user_id uuid` (FK)
- `created_at timestamptz`
**PK/Unique:** (post_id, user_id)

### 4.3 `post_comments`
- `id uuid` (PK)
- `post_id uuid` (FK)
- `user_id uuid` (FK)
- `comment text`
- `created_at timestamptz`

### 4.4 `post_saves`
- `post_id uuid`
- `user_id uuid`
- `created_at timestamptz`
**Unique:** (post_id, user_id)

---

## 5) Marketplace — Sifariş Modulı

### 5.1 `market_products`
- `id uuid` (PK)
- `title text`
- `price numeric`
- `image_path text`
- `is_active boolean`
- `created_at timestamptz`

### 5.2 `orders`
- `id uuid` (PK)
- `user_id uuid` (FK)
- `status text` — `created` | `paid` | `shipped` | `cancelled`
- `total numeric`
- `created_at timestamptz`

### 5.3 `order_items`
- `id uuid` (PK)
- `order_id uuid` (FK)
- `product_id uuid` (FK → market_products.id)
- `qty int`
- `price numeric`

### 5.4 `custom_meals`
“Öz dietik yeməyini hazırla” üçün.

- `id uuid` (PK)
- `user_id uuid` (FK)
- `title text`
- `ingredients jsonb`  // [{name, grams, macros...}]
- `total_calories numeric`
- `total_carbs numeric`
- `total_protein numeric`
- `total_fat numeric`
- `created_at timestamptz`

---

## 6) Row Level Security (RLS) — Əsas Qaydalar

### 6.1 Ümumi
- Bütün `public.*` cədvəllərində RLS ON.
- `profiles`: user yalnız öz profilini update edə bilər; read public ola bilər (username/avatars üçün) və ya məhdud.

### 6.2 Subscriptions
- Student yalnız öz subscription-larını görə bilər.
- Trainer yalnız özünə aid subscription-ları görə bilər.

### 6.3 Workouts
- Trainer yalnız öz workouts-u CRUD edə bilər.
- Student yalnız abonə olduğu trainer-in workouts-larını READ edə bilər.

### 6.4 Chat
- Thread və mesajlar yalnız həmin trainer və student üçün əlçatandır.

### 6.5 Diet
- Student yalnız öz diet planlarını görür/edit edir (draft/pending).
- Trainer yalnız öz tələbələrinin diet planlarını görür və edit edə bilər (approval).

### 6.6 Explore
- Postlar: hamı read edə bilər (public feed) *və ya* yalnız login olmuşlar.
- Like/comment: yalnız auth user create/delete.

### 6.7 Marketplace
- Market məhsulları read public (opsional).
- Orders: user yalnız öz order-larını görə bilər.

---

## 7) RPC / Edge Functions (Tövsiyə olunan)

### 7.1 `send_question_with_limit()`
Transaction:
1) `daily_question_usage` üçün row lock
2) `count < 5` yoxla
3) message insert
4) count + 1 update

### 7.2 `add_product_to_diet_entry()`
- grams ilə macro hesablayır
- diet_entries insert edir
- week plan statusu `pending` edə bilər

### 7.3 `approve_week_plan()`
- trainer statusu `approved` edir
- note əlavə edir

> Bu RPC-lər limit və data consistency üçün çox önəmlidir.

---

## 8) Environment Variables (Flutter üçün)

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

Opsional:
- `SUPABASE_FUNCTIONS_URL` (əgər edge function-lar ayrıca idarə olunarsa)

---

## 9) Minimum MVP Sırası (Backend)

1) Auth + profiles + roles
2) trainer_plans + subscriptions
3) workouts + storage
4) chat_threads + chat_messages + daily_question_usage (RPC ilə)
5) products (barcode) + diet_week_plans + diet_entries
6) marketplace tables
7) explore (posts/likes/comments)

---

## 10) Qeydlər və Risklər

- Günlük limit: yalnız client-side yoxlama etmə. Mütləq server-side transaction/RPC.
- Storage: videolar üçün signed URL + CDN strategiyası sonradan.
- Explore feed: böyüyəndə pagination + index vacib.
- Məhsul barkod datası: API mənbə inteqrasiyası ola bilər, v1-də manual daxil etmə də mümkündür.

---

## 11) Done Kriteriyaları (Backend hazır sayılması üçün)

- RLS aktiv + policy-lər işlək
- Student trainer-in videolarına yalnız abunəliklə baxa bilir
- Günlük 5 sual limiti serverdə enforced
- Diet plan student tərəfindən əlavə olunur, trainer edit/approve edə bilir
- Products barkod ilə tapılır (ən azı katalogdan)
- Marketplace məhsulları görünür, order create olur
- Explore post create/read işləyir