package commands

import (
	"context"
	"log/slog"
)

type GetAllItemsCommand struct {
	*slog.Logger
}


func (c *GetAllItemsCommand) registerLog(l *slog.Logger) {
    c.Logger = l
}

func (c *GetAllItemsCommand) Name() string {
	return "getAllItems"
}

func (c *GetAllItemsCommand) Do(s *State) error {
	res, err := s.Db.GetAllGoods(context.Background())
	if err != nil {
		return err
	}
    for _, r := range res {
        c.Info("Item", slog.String("ItemName", r.Name), slog.Any("ItemRow", r))
    }
	return nil
}
