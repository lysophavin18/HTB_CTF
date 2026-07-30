package dispatch

import "sync"

const maxQueue = 100

type Queue struct {
	mu    sync.Mutex
	items []string
}

func New() *Queue { return &Queue{} }

func (q *Queue) Enqueue(path string) {
	q.mu.Lock()
	defer q.mu.Unlock()
	if len(q.items) >= maxQueue {
		return
	}
	q.items = append(q.items, path)
}

func (q *Queue) Drain() []string {
	q.mu.Lock()
	defer q.mu.Unlock()
	out := q.items
	q.items = nil
	return out
}
