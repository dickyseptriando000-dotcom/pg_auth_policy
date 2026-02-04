CREATE TABLE pg_auth_policy_users (
    username TEXT PRIMARY KEY,
    password TEXT NOT NULL,
    updated_at TIMESTAMP DEFAULT now()
);

CREATE OR REPLACE FUNCTION pg_auth_policy.create_policy(user_name TEXT)
RETURNS void AS $$
BEGIN
    INSERT INTO pg_auth_policy_users(username, password)
    VALUES (user_name, 'defaultpassword')
    ON CONFLICT (username) DO NOTHING;
END;
$$ LANGUAGE plpgsql;
