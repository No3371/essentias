INSERT INTO essentias.concept (concept_name) VALUES
('global'),('actor'), ('concept'), ('instance'), ('event'),
('knowledge'), -- Every knowledge entry (to be referenced) should be its own knowledge instance.
('belief'), -- Every belief entry (to be referenced) should be its own belief instance. These are to be used to know/believe someone knowing/believing something
('true'), -- either true or not true, no 'false' required
('right'), ('wrong'), -- not right does not mean wrong
('possible'), -- not possible means impossible
('morning'), ('afternoon'), ('evening'), ('night'), ('early-morning'),
('body'), ('soul'), ('consciousness'),
-- Styles/Impressions
('expensive'), ('cheap'),
('elaborate'), ('plain'),
('skimpy'), ('covering'),
('flashy'), ('inconspicuous'),
('edgy'), ('conservative'),
('formal'), ('casual'),
('tight-fitting'), ('loose-fitting'),
('colorful'),
('gender-neutral'),
-- Taste
('sweet'), ('sour'), ('salty'), ('bitter'), ('spicy'),
('juicy'),
-- Color
('red'), ('green'), ('blue'), ('yellow'), ('purple'), ('orange'), ('brown'), ('black'), ('white'),
-- Some random item properties
('soft'),
('rough'),
('sharp'),
('pristine'),
('heavy'),
('durable'),
('delicate'),
('tiny'), ('small'), ('medium'), ('large'), ('huge'), ('enormous'),
('edible'), ('equipable'), ('valuable'), ('consumable'), ('material'),
('powder'), ('liquid'), ('gas'),
('potion'), ('health potion'),
('bread'), ('toast'),
('replenishing hp'),
('hp'), ('mp'), ('sp'),
('+hp'), ('+mp'), ('+sp'),
('clothing'), ('armor'), ('helmet'), ('chestplate'), ('leggings'), ('boots'),
('shirt'), ('skirt'), ('sweater'), ('coat');;

INSERT INTO concept_relation (concept_id, relation_id, object_id, object2_id, relevance) VALUES
(
    (SELECT concept_id FROM concept WHERE concept_name = 'potion'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'consumable'),
    NULL,
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'potion'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'liquid'),
    NULL,
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'health potion'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'potion'),
    NULL,
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'health potion'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is for ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'replenishing'),
    (SELECT concept_id FROM concept WHERE concept_name = 'hp'),
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'bread'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'edible'),
    NULL,
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'toast'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'bread'),
    NULL,
    1.0
);

INSERT INTO essentias.concept_param_numeric (concept_id, param_type_id, param_value) VALUES
(
    (SELECT concept_id FROM concept WHERE concept_name = 'toast'),
    (SELECT param_type_id FROM param_type WHERE param_concept_id = '+hp'),
    10
);

INSERT INTO essentias.concept_relation (concept_id, relation_id, object_id, object2_id, relevance) VALUES
(
    (SELECT concept_id FROM concept WHERE concept_name = 'clothing'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'equipable'),
    NULL,
    1.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'shirt'),
    (SELECT relation_id FROM relation WHERE relation_name = 'is a class of ?'),
    (SELECT concept_id FROM concept WHERE concept_name = 'clothing'),
    NULL,
    1.0
);

INSERT INTO essentias.concept_param_numeric (concept_id, param_type_id, param_value) VALUES
(
    (SELECT concept_id FROM concept WHERE concept_name = 'shirt'),
    (SELECT param_type_id FROM param_type WHERE param_concept_id = 'covering'),
    0.7
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'shirt'),
    (SELECT param_type_id FROM param_type WHERE param_concept_id = 'colorful'),
    0.0
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'shirt'),
    (SELECT param_type_id FROM param_type WHERE param_concept_id = 'formal'),
    0.3
),
(
    (SELECT concept_id FROM concept WHERE concept_name = 'shirt'),
    (SELECT param_type_id FROM param_type WHERE param_concept_id = 'conservative'),
    0.75
);