-- FitCoach Phase 4: Coach-Athlete Relationships & Video Assignments
-- Run this in Supabase SQL Editor (Dashboard > SQL Editor)

-- 1. Coach-Athlete relationship table
CREATE TABLE IF NOT EXISTS public.coach_athletes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coach_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  athlete_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  status TEXT CHECK (status IN ('pending', 'active', 'removed')) DEFAULT 'pending',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(coach_id, athlete_id)
);

ALTER TABLE public.coach_athletes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Coaches can see their athletes"
  ON public.coach_athletes FOR SELECT
  USING (auth.uid() = coach_id OR auth.uid() = athlete_id);

CREATE POLICY "Coaches can add athletes"
  ON public.coach_athletes FOR INSERT
  WITH CHECK (auth.uid() = coach_id);

CREATE POLICY "Coaches can update relationship"
  ON public.coach_athletes FOR UPDATE
  USING (auth.uid() = coach_id);

-- 2. Video assignments table (Gumlet asset references)
CREATE TABLE IF NOT EXISTS public.video_assignments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coach_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  athlete_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  gumlet_asset_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  is_watched BOOLEAN DEFAULT FALSE,
  assigned_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.video_assignments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Coaches can manage their video assignments"
  ON public.video_assignments FOR ALL
  USING (auth.uid() = coach_id);

CREATE POLICY "Athletes can view their assigned videos"
  ON public.video_assignments FOR SELECT
  USING (auth.uid() = athlete_id);

CREATE POLICY "Athletes can mark videos as watched"
  ON public.video_assignments FOR UPDATE
  USING (auth.uid() = athlete_id)
  WITH CHECK (auth.uid() = athlete_id);
