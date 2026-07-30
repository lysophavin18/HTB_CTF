package auth

import (
	"crypto/rand"
	"encoding/hex"
	"errors"
	"os"
	"strings"
	"sync"

	"github.com/jinzhu/gorm"
	_ "github.com/jinzhu/gorm/dialects/sqlite"
	qorauth "github.com/qor/auth"
	"github.com/qor/auth/auth_identity"
	"github.com/qor/auth/providers/password"
	"github.com/qor/auth/providers/password/encryptor"
)

const (
	MaintainerLogin  = "dms@htb.com"
	WardenLogin      = "warden@htb.com"
	ConservatorLogin = "conservator@htb.com"
)

var ErrCredentialReissueForbidden = errors.New("credential reissue forbidden")

type Authenticator struct {
	db  *gorm.DB
	qor *qorauth.Auth
	enc encryptor.Interface

	mu       sync.RWMutex
	sessions map[string]string
	roles    map[string]roleSet
}

func New() *Authenticator {
	gormDB, err := gorm.Open("sqlite3", "file:registry?mode=memory&cache=shared")
	if err != nil {
		panic(err)
	}
	gormDB.DB().SetMaxOpenConns(1)

	gormDB.AutoMigrate(&auth_identity.AuthIdentity{})

	qor := qorauth.New(&qorauth.Config{DB: gormDB})
	provider := password.New(&password.Config{})
	qor.RegisterProvider(provider)

	a := &Authenticator{
		db:       gormDB,
		qor:      qor,
		enc:      provider.Encryptor,
		sessions: make(map[string]string),
		roles:    make(map[string]roleSet),
	}

	seed := map[string]struct {
		password string
		roles    roleSet
	}{
		MaintainerLogin:  {password: randToken(24), roles: roleSet{RoleMaintainer: true}},
		WardenLogin:      {password: wardenPassword(), roles: roleSet{RoleService: true}},
		ConservatorLogin: {password: randToken(24), roles: roleSet{RoleCurator: true}},
	}
	for uid, account := range seed {
		hash, _ := a.enc.Digest(account.password)
		a.db.Create(&auth_identity.AuthIdentity{Basic: auth_identity.Basic{
			Provider: "password", UID: uid, EncryptedPassword: hash,
		}})
		a.roles[uid] = account.roles
	}
	return a
}

func wardenPassword() string {
	if p := os.Getenv("WARDEN_PASSWORD"); p != "" {
		return p
	}
	return randToken(24)
}

func (a *Authenticator) Register(login, pwd string) error {
	login = strings.TrimSpace(login)
	if login == "" || pwd == "" {
		return errors.New("email and password are required")
	}
	var existing auth_identity.AuthIdentity
	if !a.db.Where("provider = ? AND uid = ?", "password", login).First(&existing).RecordNotFound() {
		return errors.New("an account with that email already exists")
	}
	hash, err := a.enc.Digest(pwd)
	if err != nil {
		return err
	}
	if err := a.db.Create(&auth_identity.AuthIdentity{Basic: auth_identity.Basic{
		Provider: "password", UID: login, EncryptedPassword: hash,
	}}).Error; err != nil {
		return err
	}
	a.mu.Lock()
	a.roles[login] = roleSet{RoleViewer: true}
	a.mu.Unlock()
	return nil
}

func (a *Authenticator) Login(login, pwd string) (string, bool) {
	login = strings.TrimSpace(login)
	var ai auth_identity.AuthIdentity
	if a.db.Where("provider = ? AND uid = ?", "password", login).First(&ai).RecordNotFound() {
		return "", false
	}
	if a.enc.Compare(ai.EncryptedPassword, strings.TrimSpace(pwd)) != nil {
		return "", false
	}
	sid := randToken(32)
	a.mu.Lock()
	a.sessions[sid] = ai.UID
	a.mu.Unlock()
	return sid, true
}

func (a *Authenticator) Logout(sid string) {
	a.mu.Lock()
	delete(a.sessions, sid)
	a.mu.Unlock()
}

func (a *Authenticator) uidForSession(sid string) string {
	a.mu.RLock()
	defer a.mu.RUnlock()
	return a.sessions[sid]
}

func (a *Authenticator) rolesForUID(uid string) (roleSet, bool) {
	a.mu.RLock()
	defer a.mu.RUnlock()

	roles, ok := a.roles[uid]
	if !ok {
		return nil, false
	}
	cloned := make(roleSet, len(roles))
	for role, assigned := range roles {
		cloned[role] = assigned
	}
	return cloned, true
}

func (a *Authenticator) ResetPassword(token, newPassword string) (string, error) {
	claims, err := a.qor.ValidateClaims(token)
	if err != nil {
		return "", err
	}
	if err := claims.Valid(); err != nil {
		return "", err
	}
	uid := claims.Id
	if uid != MaintainerLogin {
		return "", errors.New("invalid account")
	}
	if err := a.setPassword(uid, newPassword); err != nil {
		return "", err
	}
	return uid, nil
}

func (a *Authenticator) ReissueCredential(actorUID, targetUID, newPassword string) error {
	actorRoles, actorExists := a.rolesForUID(actorUID)
	targetRoles, targetExists := a.rolesForUID(targetUID)
	if !actorExists || !targetExists || !canReissueCredential(actorRoles, targetRoles) {
		return ErrCredentialReissueForbidden
	}
	return a.setPassword(targetUID, newPassword)
}

func (a *Authenticator) setPassword(uid, newPassword string) error {
	var ai auth_identity.AuthIdentity
	if a.db.Where("provider = ? AND uid = ?", "password", uid).First(&ai).RecordNotFound() {
		return errors.New("invalid account")
	}
	hash, err := a.enc.Digest(strings.TrimSpace(newPassword))
	if err != nil {
		return err
	}
	ai.EncryptedPassword = hash
	return a.db.Save(&ai).Error
}

func randToken(n int) string {
	b := make([]byte, n)
	_, _ = rand.Read(b)
	return hex.EncodeToString(b)
}
