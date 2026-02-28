import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_container.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  // 0: Workout (İdman), 1: Nutrition (Yemək)
  int _selectedTab = 0;
  // Day selection mock state
  final List<String> _days = ['B.b.', 'B.e.', 'Ç.a.', 'Ç.', 'C.a.', 'C.', 'Ş.'];
  int _selectedDayIndex = 1; // "B.e." / "Today"

  void _switchTab(int index) {
    if (_selectedTab != index) {
      HapticFeedback.lightImpact(); // Modern mobile interaction
      setState(() => _selectedTab = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF9FAFB), Color(0xFFF3F4F6)],
        ),
      ),
      child: Stack(
        children: [
          // Subtle background decorative blobs
          Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.05),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            right: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFEC4899).withValues(alpha: 0.05),
              ),
            ),
          ),
          // Main Content
          SafeArea(
            child: Column(
              children: [
                _PlanTopBar(
                  selectedDayLabel: _days[_selectedDayIndex],
                  onCalendarTap: () => HapticFeedback.mediumImpact(),
                ),
                _SegmentedTabs(
                  selectedIndex: _selectedTab,
                  onTabChanged: _switchTab,
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      HapticFeedback.lightImpact();
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    color: AppColors.primary,
                    child: GestureDetector(
                      onHorizontalDragEnd: (details) {
                        // Swipe gestures to change tabs
                        if (details.primaryVelocity! > 300) {
                          // Swipe Right
                          if (_selectedTab > 0) _switchTab(_selectedTab - 1);
                        } else if (details.primaryVelocity! < -300) {
                          // Swipe Left
                          if (_selectedTab < 1) _switchTab(_selectedTab + 1);
                        }
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _selectedTab == 0
                            ? const _WorkoutPlanView(key: ValueKey('Workout'))
                            : const _NutritionPlanView(key: ValueKey('Nutrition')),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanTopBar extends StatelessWidget {
  final String selectedDayLabel;
  final VoidCallback onCalendarTap;

  const _PlanTopBar({required this.selectedDayLabel, required this.onCalendarTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Plan', style: AppTheme.heading(size: 28)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text('Bu gün: ', style: AppTheme.body(color: AppColors.textGrey, size: 14)),
                  Text(selectedDayLabel, style: AppTheme.body(color: AppColors.primary, size: 14, weight: FontWeight.w600)),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: onCalendarTap,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 48,
              height: 48, // >= 48px touch target
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentedTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const _SegmentedTabs({required this.selectedIndex, required this.onTabChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      height: 54, // large touch target
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              title: 'İdman Planı',
              isActive: selectedIndex == 0,
              onTap: () => onTabChanged(0),
            ),
          ),
          Expanded(
            child: _TabButton(
              title: 'Yemək Planı',
              isActive: selectedIndex == 1,
              onTap: () => onTabChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({required this.title, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isActive
              ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 2))]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: AppTheme.heading(
            size: 15,
            color: isActive ? Colors.white : AppColors.textGrey,
          ),
        ),
      ),
    );
  }
}

class _WorkoutPlanView extends StatelessWidget {
  const _WorkoutPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        _WorkoutSummaryCard(),
        const SizedBox(height: 24),
        _GroupHeader(title: 'Warm-up (İsinmə)'),
        _WorkoutRowItem(
          exercise: 'Dinamik dartınma',
          setsReps: '1 set x 5 dəq',
          rest: '-',
          difficulty: 'Beginner',
          isCompleted: true,
        ),
        _WorkoutRowItem(
          exercise: 'Jumping Jacks',
          setsReps: '3 set x 30 san',
          rest: '15 san',
          difficulty: 'Beginner',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Qol çevirmələri',
          setsReps: '2 set x 15 təkrar',
          rest: '10 san',
          difficulty: 'Beginner',
          isCompleted: false,
        ),
        const SizedBox(height: 16),
        _GroupHeader(title: 'Əsas Məşq (Full Body)'),
        _WorkoutRowItem(
          exercise: 'Squat',
          setsReps: '4 set x 12 təkrar',
          rest: '60 san',
          difficulty: 'Intermediate',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Push-ups (Jim)',
          setsReps: '3 set x 15 təkrar',
          rest: '45 san',
          difficulty: 'Intermediate',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Lunges',
          setsReps: '3 set x 20 təkrar',
          rest: '45 san',
          difficulty: 'Intermediate',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Plank',
          setsReps: '3 set x 45 san',
          rest: '30 san',
          difficulty: 'Advanced',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Dumbbell Rows (Qantel çəkmə)',
          setsReps: '3 set x 12 təkrar',
          rest: '45 san',
          difficulty: 'Intermediate',
          isCompleted: false,
        ),
        const SizedBox(height: 16),
        _GroupHeader(title: 'Cool-down (Soyuma)'),
        _WorkoutRowItem(
          exercise: 'Statik dartınma',
          setsReps: '1 set x 5 dəq',
          rest: '-',
          difficulty: 'Beginner',
          isCompleted: false,
        ),
        _WorkoutRowItem(
          exercise: 'Uşaq pozası (Child\'s pose)',
          setsReps: '1 set x 60 san',
          rest: '-',
          difficulty: 'Beginner',
          isCompleted: false,
        ),
        const SizedBox(height: 32),
        SizedBox(
          height: 56,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => HapticFeedback.heavyImpact(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Günü Tamamla', style: AppTheme.heading(size: 16, color: Colors.white)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                  child: const Text('1/10', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _NutritionPlanView extends StatelessWidget {
  const _NutritionPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        _NutritionSummaryCard(),
        const SizedBox(height: 24),
        _GroupHeader(title: 'Səhər yeməyi'),
        _NutritionRowItem(
          meal: 'Yulaf sıyığı (Giləmeyvəli)',
          portion: '200q',
          cals: '320 kkal',
          macros: const ['P 12q', 'C 45q', 'F 8q'],
          isCompleted: true,
        ),
        _NutritionRowItem(
          meal: 'Qaynadılmış yumurta',
          portion: '2 ədəd',
          cals: '140 kkal',
          macros: const ['P 12q', 'C 1q', 'F 10q'],
          isCompleted: true,
        ),
        const SizedBox(height: 16),
        _GroupHeader(title: 'Qəlyanaltı (Ara öğün)'),
        _NutritionRowItem(
          meal: 'Badam və Qoz miksi',
          portion: '30q',
          cals: '180 kkal',
          macros: const ['P 5q', 'C 6q', 'F 15q'],
          isCompleted: false,
        ),
        _NutritionRowItem(
          meal: 'Yaşıl alma',
          portion: '1 ədəd',
          cals: '95 kkal',
          macros: const ['P 0q', 'C 25q', 'F 0q'],
          isCompleted: false,
        ),
        const SizedBox(height: 16),
        _GroupHeader(title: 'Nahar'),
        _NutritionRowItem(
          meal: 'Toyuq döşü və Qarabaşaq',
          portion: '150q toyuq + 100q qarabaşaq',
          cals: '450 kkal',
          macros: const ['P 40q', 'C 50q', 'F 10q'],
          isCompleted: false,
        ),
        _NutritionRowItem(
          meal: 'Təzə tərəvəz salatı (Zeytun yağı ilə)',
          portion: '150q',
          cals: '120 kkal',
          macros: const ['P 2q', 'C 10q', 'F 9q'],
          isCompleted: false,
        ),
        const SizedBox(height: 16),
        _GroupHeader(title: 'Şam'),
        _NutritionRowItem(
          meal: 'Qızılbalıq və Buxarda bişmiş brokoli',
          portion: '120q balıq + 100q brokoli',
          cals: '380 kkal',
          macros: const ['P 35q', 'C 10q', 'F 18q'],
          isCompleted: false,
        ),
        const SizedBox(height: 32),
        // Shopping List Card
        GlassContainer(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.shopping_cart_outlined, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text('Bugünkü alış-veriş', style: AppTheme.heading(size: 16)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => HapticFeedback.lightImpact(),
                    child: const Icon(Icons.copy_rounded, color: AppColors.textGrey, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text('• Yulaf əzməsi (50q)\n• Giləmeyvə (20q)\n• Yumurta (2 ədəd)\n• Qoz/Badam (30q)\n• Alma (1 ədəd)\n• Toyuq döşü (150q)\n• Qarabaşaq (100q)\n• Salatlıq Tərəvəz\n• Zeytun yağı\n• Qızılbalıq (120q)\n• Brokoli (100q)',
                style: AppTheme.body(size: 14, color: AppColors.textDark),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

// ━━━━━━━━━━━━ COMPONENTS ━━━━━━━━━━━━

class _WorkoutSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Günün xülasəsi', style: AppTheme.body(color: AppColors.textGrey, size: 13)),
                const SizedBox(height: 8),
                Text('10 Hərəkət • 24 Set', style: AppTheme.heading(size: 18)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.local_fire_department_outlined, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text('Təxm. 550 kkal', style: AppTheme.body(size: 13)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            width: 60,
            height: 60,
            child: Stack(
              children: [
                Center(
                  child: CircularProgressIndicator(
                    value: 0.1, // 1 of 10
                    strokeWidth: 6,
                    backgroundColor: Colors.grey.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
                Center(child: Text('10%', style: AppTheme.heading(size: 12))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Günün xülasəsi', style: AppTheme.body(color: AppColors.textGrey, size: 13)),
                  const SizedBox(height: 8),
                  Text('460 kkal alındı', style: AppTheme.heading(size: 18)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Hədəf', style: AppTheme.body(color: AppColors.textGrey, size: 13)),
                  const SizedBox(height: 8),
                  Text('1685 kkal', style: AppTheme.heading(size: 16, color: AppColors.primary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Macro Bars
          Row(
            children: [
              _MacroBar(label: 'Protein', value: '24/141g', percent: 0.17, color: const Color(0xFF3B82F6)),
              const SizedBox(width: 12),
              _MacroBar(label: 'Karbon', value: '46/157g', percent: 0.29, color: const Color(0xFF10B981)),
              const SizedBox(width: 12),
              _MacroBar(label: 'Yağ', value: '18/70g', percent: 0.25, color: const Color(0xFFF59E0B)),
            ],
          )
        ],
      ),
    );
  }
}

class _MacroBar extends StatelessWidget {
  final String label;
  final String value;
  final double percent;
  final Color color;

  const _MacroBar({required this.label, required this.value, required this.percent, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textGrey, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 6,
              backgroundColor: color.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  final String title;
  const _GroupHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Row(
        children: [
          Container(width: 4, height: 16, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 8),
          Text(title, style: AppTheme.heading(size: 16)),
        ],
      ),
    );
  }
}

class _WorkoutRowItem extends StatefulWidget {
  final String exercise;
  final String setsReps;
  final String rest;
  final String difficulty;
  final bool isCompleted;

  const _WorkoutRowItem({
    required this.exercise,
    required this.setsReps,
    required this.rest,
    required this.difficulty,
    this.isCompleted = false,
  });

  @override
  State<_WorkoutRowItem> createState() => _WorkoutRowItemState();
}

class _WorkoutRowItemState extends State<_WorkoutRowItem> {
  late bool _completed;

  @override
  void initState() {
    super.initState();
    _completed = widget.isCompleted;
  }

  void _toggle() {
    HapticFeedback.lightImpact();
    setState(() => _completed = !_completed);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        baseColor: _completed ? AppColors.success.withValues(alpha: 0.1) : Colors.white,
        child: Row(
          children: [
            // Checkbox area
            GestureDetector(
              onTap: _toggle,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 48,
                height: 48, // 48px touch target
                alignment: Alignment.center,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _completed ? AppColors.success : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: _completed ? AppColors.success : const Color(0xFFD1D5DB), width: 2),
                  ),
                  child: _completed ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _completed ? 0.5 : 1.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.exercise,
                            style: AppTheme.heading(size: 15).copyWith(
                              decoration: _completed ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                        // Difficulty Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(widget.difficulty, style: const TextStyle(fontSize: 9, color: AppColors.primary, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.repeat_rounded, size: 14, color: AppColors.textGrey),
                        const SizedBox(width: 4),
                        Text(widget.setsReps, style: AppTheme.body(size: 12, color: AppColors.textDark)),
                        const SizedBox(width: 12),
                        const Icon(Icons.hourglass_bottom_rounded, size: 14, color: AppColors.textGrey),
                        const SizedBox(width: 4),
                        Text(widget.rest, style: AppTheme.body(size: 12, color: AppColors.textDark)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Play Button
            SizedBox(
              width: 48,
              height: 48,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.play_circle_fill_rounded, color: AppColors.primary, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionRowItem extends StatefulWidget {
  final String meal;
  final String portion;
  final String cals;
  final List<String> macros;
  final bool isCompleted;

  const _NutritionRowItem({
    required this.meal,
    required this.portion,
    required this.cals,
    required this.macros,
    this.isCompleted = false,
  });

  @override
  State<_NutritionRowItem> createState() => _NutritionRowItemState();
}

class _NutritionRowItemState extends State<_NutritionRowItem> {
  late bool _completed;

  @override
  void initState() {
    super.initState();
    _completed = widget.isCompleted;
  }

  void _toggle() {
    HapticFeedback.lightImpact();
    setState(() => _completed = !_completed);
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(widget.meal),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_rounded, color: Colors.white),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        child: GlassContainer(
          padding: const EdgeInsets.all(16),
          baseColor: _completed ? AppColors.success.withValues(alpha: 0.1) : Colors.white,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: _toggle,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: _completed ? AppColors.success : Colors.transparent,
                      borderRadius: BorderRadius.circular(12), // Circular for food
                      border: Border.all(color: _completed ? AppColors.success : const Color(0xFFD1D5DB), width: 2),
                    ),
                    child: _completed ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _completed ? 0.5 : 1.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.meal,
                        style: AppTheme.heading(size: 15).copyWith(
                          decoration: _completed ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('${widget.portion} • ${widget.cals}', style: AppTheme.body(size: 12, color: AppColors.textDark)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        children: widget.macros.map((m) {
                          Color badgeC;
                          if (m.startsWith('P')) badgeC = const Color(0xFF3B82F6);
                          else if (m.startsWith('C')) badgeC = const Color(0xFF10B981);
                          else badgeC = const Color(0xFFF59E0B);

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: badgeC.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(m, style: TextStyle(fontSize: 10, color: badgeC, fontWeight: FontWeight.bold)),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('Resept', style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
