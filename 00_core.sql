CREATE TABLE essentias.actor (
    actor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    actor_data TEXT NOT NULL
);

CREATE TABLE essentias.knowledge (
    knowledge_id INTEGER PRIMARY KEY AUTOINCREMENT, -- Referenced by all specific knowledge tables.
    knowledge_type INTEGER NOT NULL, -- 1: concept, 2: concept relation, 3: instance, 4: instance relation, 5: event, 6: event relation, 7: concept param, 8: instance param, 9: event param, 10: actor knowledge
);

CREATE TABLE essentias.actor_knowledge (
    actor_id INTEGER NOT NULL,
    knowledge_id INTEGER NOT NULL,
    certainty REAL NOT NULL DEFAULT 0.0, -- 0 means "I don't know", 1 means "I know for sure"
    FOREIGN KEY (actor_id) REFERENCES essentias.actor(actor_id) ON DELETE CASCADE,
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    PRIMARY KEY (actor_id, knowledge_id)
);

CREATE INDEX idx_actor_knowledge_knowledge_id ON essentias.actor_knowledge (knowledge_id);

CREATE TABLE essentias.belief_actor_knowledge ( -- A belief is a knowledge that could be true or false.
    knowledge_id INTEGER PRIMARY KEY,
    actor_id INTEGER NOT NULL, -- Who
    actor_knowledge_id INTEGER NOT NULL, -- knows What
    FOREIGN KEY (knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    FOREIGN KEY (actor_id) REFERENCES essentias.actor(actor_id) ON DELETE CASCADE,
    FOREIGN KEY (actor_knowledge_id) REFERENCES essentias.knowledge(knowledge_id) ON DELETE CASCADE,
    UNIQUE (actor_id, actor_knowledge_id)
);

CREATE INDEX idx_belief_actor_knowledge_actor_knowledge_id ON essentias.belief_actor_knowledge (actor_knowledge_id);

CREATE TABLE essentias.relation (
    relation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    relation_name TEXT NOT NULL,
    relation_description TEXT
);

INSERT INTO essentias.relation (relation_name, relation_description) VALUES
('to ?object', '(scope)'),
('for ?purpose', '(scope)'),
('when ? is ?', '(scope)'),
('in/on/at ?location', '(scope)'),
('in/on/at ?time', '(scope)'),
('during ?period', '(scope)'), -- A scope relation does not change the meaning but limits the scope of the statement.
('is equal to ?', 'This is exactly the same as that.'),
('is not equal to ?', 'This is not exactly the same as that.'),
('is a class of ?', 'This is a class of that.'),
('is a part of ?', 'This is a ? of that.'),
('is a ?', 'This is an instance of that.'),
('is a ? of ?', 'This is a ? of that.'),
('is for ?', 'This is used to do that.'),
('is for ? ?object', 'This is used to do that (transitive).'),
('is caused by ?', 'This is caused by that.'),
('is the opposite of ?', 'This is the opposite of that.'),
('is capable of ?', 'This is capable of doing that.'),
('is ?', 'This is that (adjective).'),
('is not ?', 'This is not that (adjective).'),
('is said to be ?', 'This is said to be that (adjective).'),
('is more ? than ?', 'This is more ? than that.'),
('is less ? than ?', 'This is less ? than that.'),
('can be located in/on/at ?', 'This can be located in/on/at that.'),
('can occur during ?', 'This occurs during that (period of time or event).');

CREATE TABLE essentias.param_type (
    param_type_id INTEGER PRIMARY KEY AUTOINCREMENT,
    param_concept_id INTEGER NOT NULL,
    param_type INTEGER NOT NULL, -- 0: boolean, 1: integer, 2: real, 3: string, 4: jsonb, 5: blob
    FOREIGN KEY (param_concept_id) REFERENCES essentias.concept(concept_id) ON DELETE CASCADE,
    UNIQUE (param_concept_id)
);