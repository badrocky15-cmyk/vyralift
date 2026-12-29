-- VYRALIFT initial schema (SQLite / Cloudflare D1 compatible)
-- Store only data obtained through authorized APIs or public YouTube endpoints.

CREATE TABLE IF NOT EXISTS channels (
  channel_id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  custom_url TEXT,
  thumbnail_url TEXT,
  owner_authorized INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS daily_channel_metrics (
  channel_id TEXT NOT NULL,
  metric_date TEXT NOT NULL,
  views INTEGER,
  subscribers_gained INTEGER,
  subscribers_lost INTEGER,
  estimated_minutes_watched REAL,
  average_view_duration_seconds REAL,
  estimated_revenue REAL,
  currency_code TEXT,
  source TEXT NOT NULL,
  fetched_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (channel_id, metric_date),
  FOREIGN KEY (channel_id) REFERENCES channels(channel_id)
);

CREATE TABLE IF NOT EXISTS videos (
  video_id TEXT PRIMARY KEY,
  channel_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  published_at TEXT,
  thumbnail_url TEXT,
  duration_seconds INTEGER,
  visibility TEXT,
  last_synced_at TEXT,
  FOREIGN KEY (channel_id) REFERENCES channels(channel_id)
);

CREATE TABLE IF NOT EXISTS daily_video_metrics (
  video_id TEXT NOT NULL,
  metric_date TEXT NOT NULL,
  views INTEGER,
  likes INTEGER,
  comments INTEGER,
  shares INTEGER,
  estimated_minutes_watched REAL,
  average_view_duration_seconds REAL,
  average_view_percentage REAL,
  subscribers_gained INTEGER,
  subscribers_lost INTEGER,
  estimated_revenue REAL,
  currency_code TEXT,
  source TEXT NOT NULL,
  fetched_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (video_id, metric_date),
  FOREIGN KEY (video_id) REFERENCES videos(video_id)
);

CREATE TABLE IF NOT EXISTS competitor_channels (
  channel_id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  custom_url TEXT,
  added_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS public_competitor_videos (
  video_id TEXT PRIMARY KEY,
  channel_id TEXT NOT NULL,
  title TEXT NOT NULL,
  published_at TEXT,
  public_view_count INTEGER,
  public_like_count INTEGER,
  public_comment_count INTEGER,
  thumbnail_url TEXT,
  fetched_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (channel_id) REFERENCES competitor_channels(channel_id)
);

CREATE INDEX IF NOT EXISTS idx_channel_metrics_date
  ON daily_channel_metrics(channel_id, metric_date);
CREATE INDEX IF NOT EXISTS idx_video_metrics_date
  ON daily_video_metrics(video_id, metric_date);
CREATE INDEX IF NOT EXISTS idx_videos_channel_published
  ON videos(channel_id, published_at);
CREATE INDEX IF NOT EXISTS idx_competitor_videos_channel_published
  ON public_competitor_videos(channel_id, published_at);
