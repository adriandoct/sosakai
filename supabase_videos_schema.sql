-- ============================================================================
-- DOJO SHITO-RYU SOSA-KAI - Tabla Global de Videos para Supabase
-- Proyecto: https://rhutwbnbpkbrdgeraagk.supabase.co
-- Ejecuta este script una sola vez en Supabase -> SQL Editor -> New Query -> Run
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.dojo_videos (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'Katas Básicas',
  duration TEXT NOT NULL DEFAULT '10:00',
  level TEXT NOT NULL DEFAULT 'Todos',
  instructor TEXT NOT NULL DEFAULT 'Hanshi Jorge Jr.',
  description TEXT NOT NULL DEFAULT 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.',
  video_url TEXT NOT NULL,
  thumbnail TEXT NOT NULL DEFAULT '/karate-action.jpg',
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now())
);

-- Índices para consultas rápidas por categoría y orden de creación
CREATE INDEX IF NOT EXISTS idx_dojo_videos_category ON public.dojo_videos (category);
CREATE INDEX IF NOT EXISTS idx_dojo_videos_created_at ON public.dojo_videos (created_at ASC);

-- Trigger para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION public.set_dojo_videos_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = timezone('utc'::text, now());
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_dojo_videos_updated_at ON public.dojo_videos;
CREATE TRIGGER trg_dojo_videos_updated_at
  BEFORE UPDATE ON public.dojo_videos
  FOR EACH ROW
  EXECUTE FUNCTION public.set_dojo_videos_updated_at();

-- Seguridad: Habilitar Row Level Security (RLS)
-- Lectura pública para alumnos y senseis en todo el mundo;
-- escrituras/eliminaciones únicamente desde el servidor con SUPABASE_SECRET_KEY.
ALTER TABLE public.dojo_videos ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "dojo_videos_public_read" ON public.dojo_videos;
CREATE POLICY "dojo_videos_public_read"
  ON public.dojo_videos
  FOR SELECT
  TO anon, authenticated
  USING (true);

-- Cargar los 17 videos oficiales actuales clasificados por categoría sin borrar ni duplicar
INSERT INTO public.dojo_videos (id, title, category, duration, level, instructor, description, video_url, thumbnail)
VALUES
  ('SR-REIHO-01', '1 GREETING CEREMONY REIHO 礼法', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/qfvwey3AdmA?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/qfvwey3AdmA/hqdefault.jpg'),
  ('SR-JUNBI-01', '2A JUNBI UNDŌ FIRST PART', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/oWixk1aW_0k?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/oWixk1aW_0k/hqdefault.jpg'),
  ('SR-JUNBI-02', '2B JUNBI UNDŌ SECOND PART', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/6ppuEOzWkm8?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/6ppuEOzWkm8/hqdefault.jpg'),
  ('SR-SHOSHINSHA-P1', '1 SHOSHINSHA PROGRAM 1', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/xumZJSX0A5o?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/xumZJSX0A5o/hqdefault.jpg'),
  ('SR-SHOSHINSHA-P2', '2 SHOSHINSHA PROGRAM 2', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/sa9-dmj6Bio?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/sa9-dmj6Bio/hqdefault.jpg'),
  ('SR-SHOSHINSHA-P3', '3 SHOSHINSHA PROGRAM 3', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/ZalNVWOQhZw?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/ZalNVWOQhZw/hqdefault.jpg'),
  ('SR-SHOSHINSHA-P4', '4 SHOSHINSHA PROGRAM 4', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/XWeN3Fg1wr8?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/XWeN3Fg1wr8/hqdefault.jpg'),
  ('SR-SHOSHINSHA-P5', '5 SHOSHINSHA PROGRAM 5', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/mJAW_NqLZl4?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/mJAW_NqLZl4/hqdefault.jpg'),
  ('SR-SHOSHINSHA-R1', '1 SHOSHINSHA REVIEW 1', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/qAgu67V084g?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/qAgu67V084g/hqdefault.jpg'),
  ('SR-SHOSHINSHA-R2', '2 SHOSHINSHA REVIEW 2', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/Qp_haJk4Wn0?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/Qp_haJk4Wn0/hqdefault.jpg'),
  ('SR-KIHON-KATAS-01', 'KIHON NO KATAS', 'Katas Básicas', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/0k8p-7SDNEA?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/0k8p-7SDNEA/hqdefault.jpg'),
  ('SR-MABUNI-YOTSU-01', 'MABUNI YOTSU NO KATAS', 'Katas Elementales', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/uLkBMl38W9w?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/uLkBMl38W9w/hqdefault.jpg'),
  ('SR-SAKUGAWA-TEN-01', 'SAKUGAWA TEN NO KATA', 'Katas Elementales', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/M_9WqjZ0V7w?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/M_9WqjZ0V7w/hqdefault.jpg'),
  ('SR-KUNIBA-SHIHO-01', 'KUNIBA SHIHO NO KATA', 'Katas Intermedias', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/3k20c-S9VA4?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/3k20c-S9VA4/hqdefault.jpg'),
  ('SR-NIPPON-KOTAI-01', 'NIPPON KOTAI RHIN', 'Katas Intermedias', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/czUKIpUy4bE?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/czUKIpUy4bE/hqdefault.jpg'),
  ('SR-ITOSU-PINNAN-01', '1 ITOSU PINNAN NIDAN VISTA FRENTE', 'Primera Kata Fundamental', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/rRjkuLJRoDE?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/rRjkuLJRoDE/hqdefault.jpg'),
  ('SR-ITOSU-PINNAN-02', '2 ITOSU PINNAN NIDAN VISTA TRASERA', 'Primera Kata Fundamental', '10:00', 'Todos', 'Hanshi Jorge Jr.', 'Video instructivo oficial del Dojo Shito-Ryu Sosa-Kai.', 'https://www.youtube-nocookie.com/embed/BvefwaP_swg?autoplay=1&rel=0&playsinline=1', 'https://img.youtube.com/vi/BvefwaP_swg/hqdefault.jpg')
ON CONFLICT (id) DO UPDATE SET
  title = EXCLUDED.title,
  category = EXCLUDED.category,
  duration = EXCLUDED.duration,
  level = EXCLUDED.level,
  instructor = EXCLUDED.instructor,
  description = EXCLUDED.description,
  video_url = EXCLUDED.video_url,
  thumbnail = EXCLUDED.thumbnail;
