CREATE TABLE sezuhedji (
	cmene TEXT NOT NULL,
	velcki TEXT NOT NULL,
	detri_co_tolsti INTEGER NOT NULL,
	detri_co_sisti INTEGER,
	PRIMARY KEY (cmene, detri_co_tolsti)
);

CREATE TABLE vlipa_mxid (
	mxid TEXT NOT NULL,
	kumfaId TEXT NOT NULL,
	nivlipa INTEGER NOT NULL,
	PRIMARY KEY (mxid, kumfaId, nivlipa)
);

CREATE TABLE klesi (
	sub TEXT NOT NULL,
	super TEXT NOT NULL,
	PRIMARY KEY (sub, super)
);
