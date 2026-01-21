-- db/seed.sql
-- NetCommerce (refactor v2)
-- Dados iniciais mínimos para desenvolvimento

BEGIN;

-- ====== Roles ======
INSERT INTO roles (name)
VALUES
    ('ADMIN'),
    ('CLIENT')
    ON CONFLICT (name) DO NOTHING;

-- ====== Usuários ======
-- password_hash aqui é PLACEHOLDER
-- depois será gerado pela aplicação (bcrypt / argon2)

INSERT INTO users (email, password_hash, name)
VALUES
    ('admin@netcommerce.local', 'hashed_admin_password', 'Administrador'),
    ('client@netcommerce.local', 'hashed_client_password', 'Cliente')
    ON CONFLICT (email) DO NOTHING;

-- ====== Associação usuário ↔ role ======
-- Admin
INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id
FROM users u, roles r
WHERE u.email = 'admin@netcommerce.local'
  AND r.name = 'ADMIN'
    ON CONFLICT DO NOTHING;

-- Cliente
INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id
FROM users u, roles r
WHERE u.email = 'client@netcommerce.local'
  AND r.name = 'CLIENT'
    ON CONFLICT DO NOTHING;

COMMIT;
