
CREATE TABLE essentias.concept (
    concept_id INTEGER PRIMARY KEY AUTOINCREMENT,
    concept_name TEXT NOT NULL,
    concept_data TEXT
);
    
CREATE TABLE essentias.concept_relation ( -- A concept that is a property involving another concept.
    concept_relation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    concept_id INTEGER NOT NULL,
    relation_id INTEGER NOT NULL,
    object_id INTEGER NOT NULL,
    object2_id INTEGER NOT NULL DEFAULT 0,
    scope_relation_id INTEGER NOT NULL DEFAULT 0,
    scope_object_id INTEGER NOT NULL DEFAULT 0,
    scope_object2_id INTEGER NOT NULL DEFAULT 0,
    relevance REAL NOT NULL DEFAULT 0.0
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (object_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (object2_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_object_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_object2_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    UNIQUE (concept_id, relation_id, object_id, object2_id, scope_relation_id, scope_object_id, scope_object2_id) -- This requires all those columns to be non-null.
);

CREATE INDEX idx_concept_relation_relation_id_object_id_object2_id ON essentias.concept_relation (relation_id, object_id, object2_id);

CREATE TABLE essentias.concept_param_boolean (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.concept_param_integer (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value INTEGER NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.concept_param_real (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.concept_param_string (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.concept_param_jsonb (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.concept_param_blob (
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

-- INSERT INTO essentias.concept_relation (concept_id, relation_id, object_concept_id) VALUES
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'human'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a class of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'animal')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'body'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a part of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'animal')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'wolf'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a class of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'animal')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'meat'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a part of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'body')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'meat'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a class of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'food')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'food'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is edible ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'edible')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'rock'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a class of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'material')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'rock'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'hard')
-- );

-- Consider devine characters in mythologies, who sometimes are said to possesses multiple avatars that simultaneously exist accross different places and times.
-- Every avatar is the deity, and yet the deity is not reducible to any of its avatars; each manifestation stands on its own independently.
-- This captures the idea of a person or any singular, uniquely identifiable entity, becomes a concept when it's identified and given individuality, rather than simply remaining a physical instance.
-- In linguistic and philosophical terms, any "Jack" is never just "a Jack", nor "a human male whose name happens to be Jack", but "that Jack".
-- This leads to a important principle: any unique individual entity in the gameworld should be of its own concept.
-- Even in mmo settings, every player character should be a concept.

-- INSERT INTO essentias.concept_relation (concept_id, relation_id, object_concept_id) VALUES
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'Jack0'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'human')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'Jack0'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is a friend of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'John0')
-- ),
-- (
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'Jack0'),
--     (SELECT relation_id FROM essentias.relation WHERE relation_name = 'is capable of ?'),
--     (SELECT concept_id FROM essentias.concept WHERE concept_name = 'crafting')
-- );

-- Jack0 *is a *friend* of* John0
-- John0 is a acquaintance of Jack0