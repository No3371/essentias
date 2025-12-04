
CREATE TABLE event (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_data TEXT NOT NULL, -- Who do/did what when where why. Complete event data.
    created_at INTEGER NOT NULL,
);

CREATE TABLE event_relation (
    event_relation_id INTEGER PRIMARY KEY AUTOINCREMENT,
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
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (relation_id) REFERENCES relation(relation_id) ON DELETE CASCADE,
    FOREIGN KEY (scope_relation_id) REFERENCES relation(relation_id) ON DELETE CASCADE,
    UNIQUE (event_id, relation_id, object_type, object_id, object2_type, object2_id, scope_object_type, scope_object_id, scope_object2_type, scope_object2_id)
);

CREATE INDEX idx_event_relation_relation_id_object_id_object2_id ON event_relation (relation_id, object_id, object2_id);

CREATE TABLE evidx_weekday (
    event_id INTEGER NOT NULL,
    weekday_num INTEGER NOT NULL, -- day of week, 0-6 (0 is Sunday)
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
    PRIMARY KEY (event_id, weekday_num)
);

CREATE INDEX idx_evidx_weekday_weekday_num ON evidx_weekday (weekday_num);

CREATE TABLE evidx_dayhour (
    event_id INTEGER NOT NULL,
    dayhour_num INTEGER NOT NULL, -- hour of day, 0-23
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
    PRIMARY KEY (event_id, dayhour_num)
);

CREATE INDEX idx_evidx_dayhour_dayhour_num ON evidx_dayhour (dayhour_num);

CREATE TABLE evidx_month (
    event_id INTEGER NOT NULL,
    month_num INTEGER NOT NULL, -- month of year, 0-11 (0 is January)
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
    PRIMARY KEY (event_id, month_num)
);

CREATE INDEX idx_evidx_month_month_num ON evidx_month (month_num);

CREATE TABLE evidx_monthday (
    event_id INTEGER NOT NULL,
    monthday_num INTEGER NOT NULL, -- day of month, 0-30 (0 is January 1st)
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
    PRIMARY KEY (event_id, monthday_num)
);

CREATE INDEX idx_evidx_monthday_monthday_num ON evidx_monthday (monthday_num);

CREATE TABLE evidx_period (
    event_id INTEGER NOT NULL,
    period_start_ts INTEGER NOT NULL,
    period_end_ts INTEGER NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
    PRIMARY KEY (event_id, period_start_ts, period_end_ts)
);

CREATE INDEX idx_evidx_period_period_start_period_end ON evidx_period (period_start_ts, period_end_ts);

CREATE TABLE evidx_coordinates (
    event_id INTEGER NOT NULL,
    coord_x REAL NOT NULL,
    coord_y REAL NOT NULL,
    coord_z REAL NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
);

CREATE INDEX idx_evidx_coordinates_coord_x_coord_y_coord_z ON evidx_coordinates (coord_x, coord_y, coord_z);

CREATE TABLE event_param_boolean (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BOOLEAN NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE event_param_integer (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value INTEGER NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE event_param_real (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value REAL NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE event_param_string (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value TEXT NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE event_param_jsonb (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);

CREATE TABLE event_param_blob (
    event_id INTEGER NOT NULL,
    param_type_id INTEGER NOT NULL,
    param_value BLOB NOT NULL,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (param_type_id) REFERENCES param_type(param_type_id) ON DELETE CASCADE,
    PRIMARY KEY (event_id, param_type_id)
);
