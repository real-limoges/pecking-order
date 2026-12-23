PRAGMA user_version = 1;

CREATE TABLE photos (
    content_hash TEXT PRIMARY KEY,
    format TEXT NOT NULL CHECK (format in ('jpeg', 'heic', 'hif', 'png', 'gif', 'arw', 'cr2', 'nef', 'raf', 'orf', 'dng')),
    captured_at TEXT,
    camera TEXT,
    lens TEXT,
    thumbnail_width INTEGER NOT NULL CHECK (thumbnail_width > 0),
    thumbnail_height INTEGER NOT NULL CHECK (thumbnail_height > 0),
    perceptual_hash INTEGER NOT NULL,
    blur REAL NOT NULL,
    aesthetic REAL NOT NULL CHECK (aesthetic BETWEEN -1 AND 1),
    is_utility INTEGER NOT NULL CHECK (is_utility IN (0, 1)),
    feature_print BLOB NOT NULL CHECK (length(feature_print) = 3072)
) STRICT;

CREATE TABLE files (
    path TEXT PRIMARY KEY,
    content_hash TEXT NOT NULL REFERENCES phoots (content_hash),
    size_bytes INTEGER NOT NULL CHECK (size_bytes > 0),
    modified_at TEXT NOT NULL
) STRICT;

CREATE INDEX files_by_content_hash ON files (content_hash);

CREATE TABLE pairs (
    id INTEGER PRIMARY KEY,
    left_hash TEXT NOT NULL REFERENCES photos (content_hash),
    right_hash TEXT NOT NULL REFERENCES photos (content_hash),
    choice TEXT NOT NULL CHECK (choice IN ('left', 'right', 'skip')),
    labeled_at TEXT NOT NULL,
    CHECK (left_hash <> right_hash)
) STRICT;
