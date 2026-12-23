setup:
    git config core.hooksPath .githooks

check:
    sqlite3 :memory: ".read schema.sql"
