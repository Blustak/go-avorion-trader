package commands

import (
	"log/slog"

	"github.com/Blustak/go-avorion-trader/internal/database"
)

type State struct {
	Db *database.Queries
}

type Command interface {
	Name() string
    registerLog(l *slog.Logger)
	Do(s *State) error
}

func New() map[string]Command {
	r := make(map[string]Command)
	return r
}

type CommandMap map[string]Command

func (m CommandMap) RegisterCommand(c Command, l *slog.Logger) {
    c.registerLog(l)
    m[c.Name()] = c 
}

var commands = [...]Command{
	&GetAllItemsCommand{},
}


func Default(l *slog.Logger) map[string]Command {
	m := make(CommandMap)
	for _, c := range commands {
        m.RegisterCommand(c,l)
	}
    l.Info("map initialised", slog.Any("map", m))
	return m
}
