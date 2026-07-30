package appeals

import (
	"crypto/rand"
	"encoding/hex"
	"sync"
)

const maxAppeals = 200

type Appeal struct {
	ID     string `json:"id"`
	Author string `json:"author"`
	Body   string `json:"body"`
}

type Store struct {
	mu    sync.Mutex
	items []Appeal
}

func New() *Store { return &Store{} }

func (s *Store) Add(author, body string) Appeal {
	b := make([]byte, 8)
	_, _ = rand.Read(b)
	a := Appeal{ID: hex.EncodeToString(b), Author: author, Body: body}

	s.mu.Lock()
	defer s.mu.Unlock()
	s.items = append(s.items, a)
	if len(s.items) > maxAppeals {
		s.items = s.items[len(s.items)-maxAppeals:]
	}
	return a
}

func (s *Store) List() []Appeal {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := make([]Appeal, len(s.items))
	copy(out, s.items)
	return out
}
