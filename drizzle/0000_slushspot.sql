CREATE TABLE IF NOT EXISTS users (id TEXT PRIMARY KEY, email TEXT NOT NULL UNIQUE, first_name TEXT NOT NULL, last_name TEXT NOT NULL, password_hash TEXT NOT NULL, password_salt TEXT NOT NULL, is_admin INTEGER NOT NULL DEFAULT 0, default_map_id TEXT, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS maps (id TEXT PRIMARY KEY, owner_id TEXT NOT NULL, name TEXT NOT NULL, spots_json TEXT NOT NULL DEFAULT "[]", created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(owner_id) REFERENCES users(id));
CREATE TABLE IF NOT EXISTS map_members (map_id TEXT NOT NULL, user_id TEXT NOT NULL, PRIMARY KEY(map_id, user_id), FOREIGN KEY(map_id) REFERENCES maps(id), FOREIGN KEY(user_id) REFERENCES users(id));
CREATE TABLE IF NOT EXISTS sessions (id TEXT PRIMARY KEY, user_id TEXT NOT NULL, expires_at TEXT NOT NULL, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(user_id) REFERENCES users(id));
CREATE INDEX IF NOT EXISTS sessions_user_idx ON sessions(user_id);
CREATE INDEX IF NOT EXISTS map_members_user_idx ON map_members(user_id);

CREATE TABLE IF NOT EXISTS app_settings (key TEXT PRIMARY KEY, value_json TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);

CREATE TRIGGER IF NOT EXISTS cleanup_deleted_user BEFORE DELETE ON users BEGIN
  DELETE FROM map_members WHERE map_id IN (SELECT id FROM maps WHERE owner_id=OLD.id);
  DELETE FROM maps WHERE owner_id=OLD.id;
  DELETE FROM map_members WHERE user_id=OLD.id;
  DELETE FROM sessions WHERE user_id=OLD.id;
END;
