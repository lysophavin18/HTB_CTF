package auth

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func (a *Authenticator) Identify(c *gin.Context) Identity {
	sid := sessionToken(c)
	if sid == "" {
		return Identity{Sub: "anonymous", Role: RoleAnonymous}
	}
	uid := a.uidForSession(sid)
	if uid == "" {
		return Identity{Sub: "anonymous", Role: RoleAnonymous}
	}
	roles, ok := a.rolesForUID(uid)
	if !ok {
		return Identity{Sub: "anonymous", Role: RoleAnonymous}
	}
	return newIdentity(uid, roles)
}

func (a *Authenticator) requirePermission(permission Permission, unauthenticatedMessage, forbiddenMessage string) gin.HandlerFunc {
	return func(c *gin.Context) {
		identity := a.Identify(c)
		if identity.Role == RoleAnonymous {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": unauthenticatedMessage})
			return
		}
		if !identity.Allows(permission) {
			c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": forbiddenMessage})
			return
		}
		c.Next()
	}
}

func (a *Authenticator) RequireSession() gin.HandlerFunc {
	return a.requirePermission(PermissionRead, "sign in to view the registry", "registry access required")
}

func (a *Authenticator) RequireMaintainer() gin.HandlerFunc {
	return a.requirePermission(PermissionMaintain, "sign in required", "maintainer access required")
}

func (a *Authenticator) RequireAppealReview() gin.HandlerFunc {
	return a.requirePermission(PermissionReviewAppeals, "sign in required", "appeal review access required")
}

func (a *Authenticator) RequireCredentialReissue() gin.HandlerFunc {
	return a.requirePermission(PermissionCredentialReissue, "sign in required", "credential reissue access required")
}

func (a *Authenticator) RequireModelFinalize() gin.HandlerFunc {
	return a.requirePermission(PermissionModelFinalize, "sign in required", "model finalization access required")
}

func sessionToken(c *gin.Context) string {
	if h := c.GetHeader("Authorization"); h != "" {
		return h
	}
	if ck, err := c.Cookie("cs_session"); err == nil {
		return ck
	}
	return ""
}
