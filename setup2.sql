-- Enable foreign key enforcement for the current connection
PRAGMA foreign_keys = ON;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

-- Cards table (cleaned: removed redundant self-referential foreign key)
CREATE TABLE IF NOT EXISTS cards (
    id TEXT PRIMARY KEY,                     -- Scryfall UUID
    card_name TEXT NOT NULL,                 -- Card name
    mana_cost TEXT,                          -- Mana cost in MTG syntax, e.g., "{2}{U}{R}"
    cmc REAL,                                -- Converted mana cost (number)
    colors TEXT,                             -- Comma-separated colors, e.g., "U,R"
    color_identity TEXT,                     -- Color identity (used in Commander deck building)
    type_line TEXT,                          -- Type/subtype line
    oracle_text TEXT,                        -- Card rules text
    power TEXT,                              -- Creature power (nullable)
    toughness TEXT,                          -- Creature toughness (nullable)
    loyalty INTEGER,                         -- Planeswalker loyalty (nullable)
    rarity TEXT,                             -- "common", "uncommon", "rare", "mythic"
    set_name TEXT,                           -- Set the card is from
    set_code TEXT,                           -- Set code
    is_commander INTEGER NOT NULL DEFAULT 0 CHECK (is_commander IN (0,1))
);

-- Decks: each deck belongs to a user and may have a commander card.
-- If a referenced commander card is deleted, set commander_id to NULL (safer than deleting the deck).
CREATE TABLE IF NOT EXISTS decks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    commander_id TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (commander_id) REFERENCES cards(id) ON DELETE SET NULL
);

-- Association table for cards in a deck (many-to-many)
CREATE TABLE IF NOT EXISTS deck_cards (
    deck_id INTEGER NOT NULL,
    card_id TEXT NOT NULL,
    PRIMARY KEY (deck_id, card_id),
    FOREIGN KEY (deck_id) REFERENCES decks(id) ON DELETE CASCADE,
    FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
);

-- Helpful indexes for lookups
CREATE INDEX IF NOT EXISTS idx_cards_card_name ON cards(card_name);
CREATE INDEX IF NOT EXISTS idx_deck_cards_card_id ON deck_cards(card_id);
