
-- An instance is an occurrence of a concept, which may contain specific attributes/concepts overrides.
-- For example, every apple is an instance of the concept "apple", and it may have varied freshness, sweetness, color, etc.
-- Every instance could be directly mapped to an in-game item/object/entity, etc.
-- However, it's inpractical to maintain instance rows and freshess trait rows for every single apple in a game with food freshness mechanics. It's better to have the system virtually evaluate the freshness according to their freshess values in gameplay system.
CREATE TABLE essentias.instance (
    instance_id INTEGER PRIMARY KEY AUTOINCREMENT,
    instance_data TEXT NOT NULL,
);

CREATE TABLE essentias.instance_concept ( -- An instance can be relevant to multiple concepts, any concept with relevance above 0 is used to evaluate.
    instance_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    relevance REAL NOT NULL DEFAULT 0.0,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, concept_id)
    -- Note: There's no knowledge over concepts relevant to an instance. This is about 
);

CREATE INDEX idx_instance_concept_concept_id ON essentias.instance_concept (concept_id);

CREATE TABLE essentias.instance_relation (
    instance_relation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    instance_id INTEGER NOT NULL,
    relation_id INTEGER NOT NULL,
    object_id INTEGER NOT NULL,
    object2_id INTEGER NOT NULL DEFAULT 0,
    scope_relation_id INTEGER NOT NULL DEFAULT 0,
    scope_object_id INTEGER NOT NULL DEFAULT 0,
    scope_object2_id INTEGER NOT NULL DEFAULT 0,
    object_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    object2_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    scope_object_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    scope_object2_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    rlvc_offset1 REAL NOT NULL DEFAULT 0.0, -- applied to concept's base relevance
    rlvc_multiplier REAL NOT NULL DEFAULT 1.0, -- applied to concept's base relevance + rlvc_offset1
    rlvc_offset2 REAL NOT NULL DEFAULT 0.0, -- applied to concept's (base relevance + rlvc_offset1) * rlvc_multiplier, which means if the multiplier is 0, offset2 becomes an override.
    default_knowledge REAL NOT NULL DEFAULT 0.0, -- Earth is spherical: 1.0... for whoever bears common sense.
    reference_count INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    UNIQUE (instance_id, relation_id, object_type, object_id, object2_type, object2_id, scope_object_type, scope_object_id, scope_object2_type, scope_object2_id)
);

CREATE INDEX idx_instance_relation_relation_id_object_id_object2_id ON essentias.instance_relation (relation_id, object_id, object2_id);

CREATE TABLE essentias.instance_param_boolean (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.instance_param_integer (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value INTEGER NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.instance_param_real (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.instance_param_string (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.instance_param_jsonb (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.instance_param_blob (
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);
