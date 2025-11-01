-- Migration: Add tables for storing coop game statistics and events
-- This enables tracking of kills, deaths, and other events during coop sessions

CREATE TABLE game_events (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL REFERENCES game_sessions(id) ON DELETE CASCADE,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  event_type TEXT NOT NULL, -- 'PLAYER_KILL', 'PLAYER_DEATH', 'PLAYER_DETECT', etc.
  event_data TEXT, -- JSON string with additional event details
  timestamp TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_game_events_session ON game_events(game_session_id);
CREATE INDEX idx_game_events_user ON game_events(user_id);
CREATE INDEX idx_game_events_type ON game_events(event_type);

CREATE TABLE coop_statistics (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL REFERENCES game_sessions(id) ON DELETE CASCADE,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  kills INTEGER DEFAULT 0,
  deaths INTEGER DEFAULT 0,
  detects INTEGER DEFAULT 0,
  revives INTEGER DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(game_session_id, user_id)
);

CREATE INDEX idx_coop_stats_session ON coop_statistics(game_session_id);
CREATE INDEX idx_coop_stats_user ON coop_statistics(user_id);

