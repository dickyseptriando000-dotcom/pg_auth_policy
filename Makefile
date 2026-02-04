MODULES = pg_auth_policy
EXTENSION = pg_auth_policy
DATA = sql/pg_auth_policy--1.0.sql
PG_CONFIG = pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)
include $(PGXS)
