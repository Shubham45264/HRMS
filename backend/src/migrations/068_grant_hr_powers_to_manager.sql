-- Migration 068: Grant all HR and HRManager permissions (including adding/editing employees) to MANAGER role
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'role-manager', rp.permission_id
FROM role_permissions rp
WHERE rp.role_id IN ('role-hr', 'role-hrmanager')
ON CONFLICT (role_id, permission_id) DO NOTHING;

-- Explicitly ensure employee:write and core HR permissions exist and are granted to role-manager
INSERT INTO role_permissions (role_id, permission_id)
SELECT 'role-manager', p.id
FROM permissions p
WHERE p.code IN (
  'employee:read',
  'employee:write',
  'analytics:read',
  'ats:integrate',
  'attendance:read',
  'attendance:write',
  'attendance:regularize',
  'dashboard:read',
  'deprovision:manage',
  'dept:read',
  'document:read',
  'document:write',
  'engagement:read',
  'engagement:write',
  'exit:admin',
  'exit:read',
  'exit:review',
  'exit:write',
  'expense:approve',
  'expense:read',
  'expense:write',
  'fnf:manage',
  'helpdesk:manage',
  'helpdesk:read',
  'helpdesk:write',
  'holiday:read',
  'holiday:write',
  'leave:approve',
  'leave:read',
  'leave:write',
  'notification:read',
  'notification:write',
  'org:read',
  'performance:manage',
  'performance:read',
  'performance:write',
  'probation:read',
  'probation:write',
  'request:manage',
  'request:read',
  'request:write',
  'task:read',
  'task:write',
  'training:read',
  'training:write',
  'user:read',
  'workflow:action',
  'workflow:read'
)
ON CONFLICT (role_id, permission_id) DO NOTHING;
