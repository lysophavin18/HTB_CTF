package auth

type Role string

const (
	RoleAnonymous  Role = "anonymous"
	RoleViewer     Role = "viewer"
	RoleMaintainer Role = "maintainer"
	RoleCurator    Role = "curator"
	RoleService    Role = "service"
)

type Permission string

const (
	PermissionRead              Permission = "read"
	PermissionMaintain          Permission = "maintain"
	PermissionReviewAppeals     Permission = "appeals:review"
	PermissionCredentialReissue Permission = "credential:reissue"
	PermissionModelFinalize     Permission = "model:finalize"
)

type roleSet map[Role]bool

var rolePermissions = map[Role]map[Permission]bool{
	RoleViewer: {
		PermissionRead: true,
	},
	RoleMaintainer: {
		PermissionRead:     true,
		PermissionMaintain: true,
	},
	RoleCurator: {
		PermissionRead:          true,
		PermissionReviewAppeals: true,
		PermissionModelFinalize: true,
	},
	RoleService: {
		PermissionRead:              true,
		PermissionReviewAppeals:     true,
		PermissionCredentialReissue: true,
	},
}

func (roles roleSet) Has(role Role) bool {
	return roles[role]
}

func (roles roleSet) Allows(permission Permission) bool {
	for role, assigned := range roles {
		if assigned && rolePermissions[role][permission] {
			return true
		}
	}
	return false
}

func (roles roleSet) Primary() Role {
	switch {
	case roles.Has(RoleCurator):
		return RoleCurator
	case roles.Has(RoleService):
		return RoleService
	case roles.Has(RoleMaintainer):
		return RoleMaintainer
	case roles.Has(RoleViewer):
		return RoleViewer
	default:
		return RoleAnonymous
	}
}

func canReissueCredential(actor, target roleSet) bool {
	return actor.Allows(PermissionCredentialReissue) &&
		target.Has(RoleCurator) &&
		!target.Has(RoleService)
}

type Identity struct {
	Sub   string
	Role  Role
	roles roleSet
}

func newIdentity(sub string, roles roleSet) Identity {
	return Identity{Sub: sub, Role: roles.Primary(), roles: roles}
}

func (i Identity) Allows(permission Permission) bool {
	return i.roles.Allows(permission)
}
