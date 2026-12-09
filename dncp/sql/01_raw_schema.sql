CREATE SCHEMA IF NOT EXISTS raw;

DROP TABLE IF EXISTS raw.awards;

CREATE TABLE raw.awards (
	id TEXT,
	date TEXT, 
	statusDetails TEXT, 
	status TEXT, 
	value_amount TEXT, 
	value_currency TEXT, 
	main_ocid TEXT, 
	main_id TEXT, 
	invitationID TEXT, 
	relatedBids TEXT, 
	buyer_id TEXT, 
	buyer_name TEXT
);
