CREATE TABLE sezuhedji (
	cmene TEXT NOT NULL,
	velcki TEXT NOT NULL,
	detri_co_tolsti INTEGER NOT NULL,
	detri_co_sisti INTEGER,
	PRIMARY KEY (cmene, detri_co_tolsti)
);
