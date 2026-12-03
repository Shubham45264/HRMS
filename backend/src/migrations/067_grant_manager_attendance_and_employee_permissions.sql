-- Migration 067: Ensure MANAGER role inherits all Employee permissions plus attendance regularization and leave approval
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'role-manager', rp.permission_id
FROM role_permissions rp
WHERE rp.role_id = 'role-employee'
ON CONFLICT DO NOTHING;

INSERT INTO role_permissions (role_id, permission_id)
SELECT 'role-manager', p.id
FROM permissions p
WHERE p.code IN ('attendance:read', 'attendance:write', 'attendance:regularize', 'leave:read', 'leave:write', 'leave:approve')
ON CONFLICT DO NOTHING;
