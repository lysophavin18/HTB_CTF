package store

import (
	"context"
	"fmt"
	"time"

	"github.com/redis/go-redis/v9"
)

const (
	blobKey     = "model:blob:%s"
	unsealedKey = "model:unsealed:%s"
	intakeKey   = "model:intake:%s"
	ttl         = time.Hour
)

type Drafts struct {
	ring *redis.Ring
}

func New(shards map[string]string) *Drafts {
	return &Drafts{ring: redis.NewRing(&redis.RingOptions{Addrs: shards})}
}

func (d *Drafts) Stage(ctx context.Context, token string, model []byte) error {
	if err := d.ring.Set(ctx, fmt.Sprintf(blobKey, token), model, ttl).Err(); err != nil {
		return err
	}
	if err := d.ring.Set(ctx, fmt.Sprintf(unsealedKey, token), "1", ttl).Err(); err != nil {
		return err
	}
	return d.ring.Set(ctx, fmt.Sprintf(intakeKey, token), "1", ttl).Err()
}

func (d *Drafts) ClearMarkers(ctx context.Context, token string) error {
	if err := d.ring.Del(ctx, fmt.Sprintf(unsealedKey, token)).Err(); err != nil {
		return err
	}
	return d.ring.Del(ctx, fmt.Sprintf(intakeKey, token)).Err()
}

func (d *Drafts) Withdraw(ctx context.Context, token string) (int64, error) {
	return d.ring.Del(ctx,
		fmt.Sprintf(unsealedKey, token),
		fmt.Sprintf(intakeKey, token),
		fmt.Sprintf(blobKey, token),
	).Result()
}

func (d *Drafts) Blob(ctx context.Context, token string) ([]byte, error) {
	return d.ring.Get(ctx, fmt.Sprintf(blobKey, token)).Bytes()
}

func (d *Drafts) Sealed(ctx context.Context, token string) bool {
	if d.ring.Exists(ctx, fmt.Sprintf(unsealedKey, token)).Val() != 0 {
		return false
	}
	return d.ring.Exists(ctx, fmt.Sprintf(intakeKey, token)).Val() == 0
}

func (d *Drafts) Status(ctx context.Context, token string) (blobExists, pending bool) {
	blobExists = d.ring.Exists(ctx, fmt.Sprintf(blobKey, token)).Val() == 1
	pending = d.ring.Exists(ctx, fmt.Sprintf(unsealedKey, token)).Val() == 1
	return
}
