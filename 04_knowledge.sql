
-- Knowledge is NOT fact. A fact can be unknown. A knowledge can be wrong. Therefore no foreign key constraints are needed.
-- An absence of knowledge assigned to an actor does not necessarily mean the actor does not know. THe runtime should determine the fallback knowledge for actors not assigned with knowledge.

CREATE TABLE essentias.knowledge_concept (
    knowledge_id INTEGER PRIMARY KEY,
    concept_id INTEGER NOT NULL,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    UNIQUE (concept_id)
);

CREATE TABLE essentias.knowledge_concept_relation (
    knowledge_id INTEGER PRIMARY KEY,
    concept_relation_id INTEGER NOT NULL,
    FOREIGN KEY (concept_relation_id) REFERENCES essentias.concept_relation(concept_relation_id) ON DELETE CASCADE,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    UNIQUE (concept_relation_id)
);

CREATE TABLE essentias.belief_concept_relation (
    knowledge_id INTEGER PRIMARY KEY,
    concept_id INTEGER NOT NULL,
    relation_id INTEGER NOT NULL,
    object_id INTEGER NOT NULL,
    object2_id INTEGER NOT NULL DEFAULT 0,
    scope_relation_id INTEGER NOT NULL DEFAULT 0,
    scope_object_id INTEGER NOT NULL DEFAULT 0,
    scope_object2_id INTEGER NOT NULL DEFAULT 0,
    relevance REAL NOT NULL DEFAULT 0.0,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    UNIQUE (concept_id, relation_id, object_id, object2_id, scope_relation_id, scope_object_id, scope_object2_id) -- This requires all those columns to be non-null.
);

CREATE TABLE essentias.knowledge_instance (
    knowledge_id INTEGER PRIMARY KEY,
    instance_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    UNIQUE (instance_id)
);

CREATE TABLE essentias.knowledge_instance_relation (
    knowledge_id INTEGER PRIMARY KEY,
    instance_relation_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_relation_id) REFERENCES essentias.instance_relation(instance_relation_id) ON DELETE CASCADE,
    UNIQUE (instance_relation_id)
);

CREATE TABLE essentias.belief_instance_relation ( -- A belief is a knowledge that is not necessarily true.
    knowledge_id INTEGER PRIMARY KEY,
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
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    UNIQUE (instance_id, relation_id, object_type, object_id, object2_type, object2_id, scope_object_type, scope_object_id, scope_object2_type, scope_object2_id)
);

CREATE TABLE essentias.knowledge_event (
    knowledge_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    UNIQUE (event_id)
);

CREATE TABLE essentias.knowledge_event_relation (
    knowledge_id INTEGER PRIMARY KEY,
    event_relation_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_relation_id) REFERENCES essentias.event_relation(event_relation_id) ON DELETE CASCADE,
    UNIQUE (event_relation_id)
);

CREATE TABLE essentias.belief_event_relation (
    knowledge_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL,
    relation_id INTEGER NOT NULL,
    object_id INTEGER NOT NULL,
    object2_id INTEGER NOT NULL DEFAULT 0,
    object_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    object2_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id.
    scope_relation_id INTEGER NOT NULL DEFAULT 0,
    scope_object_id INTEGER NOT NULL DEFAULT 0,
    scope_object2_id INTEGER NOT NULL DEFAULT 0,
    scope_object_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id, 2 means event_id.
    scope_object2_type INTEGER NOT NULL DEFAULT 0, -- 0 means concept_id, 1 means instance_id, 2 means event_id.
    relevance REAL NOT NULL DEFAULT 0.0,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES essentias.relation(relation_id) ON DELETE CASCADE,
    UNIQUE (event_id, relation_id, object_type, object_id, object2_type, object2_id, scope_object_type, scope_object_id, scope_object2_type, scope_object2_id)
);

CREATE TABLE essentias.knowledge_concept_param (
    knowledge_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.belief_concept_param_boolean (
    knowledge_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.belief_concept_param_numeric (
    knowledge_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.belief_concept_param_string (
    knowledge_id INTEGER NOT NULL,
    concept_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (concept_id, param_type_id)
);

CREATE TABLE essentias.knowledge_instance_param (
    knowledge_id INTEGER NOT NULL,
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.belief_instance_param_boolean (
    knowledge_id INTEGER NOT NULL,
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.belief_instance_param_numeric (
    knowledge_id INTEGER NOT NULL,
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);

CREATE TABLE essentias.belief_instance_param_string (
    knowledge_id INTEGER NOT NULL,
    instance_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (instance_id) REFERENCES essentias.instance(instance_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (instance_id, param_type_id)
);


CREATE TABLE essentias.knowledge_event_param (
    knowledge_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE essentias.belief_event_param_boolean (
    knowledge_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE essentias.belief_event_param_numeric (
    knowledge_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE essentias.belief_event_param_string (
    knowledge_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES essentias.event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES essentias.param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);