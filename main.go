package main

import (
	"database/sql"
	"fmt"
	"log/slog"
	"os"

	"github.com/Blustak/go-avorion-trader/internal/commands"
	"github.com/Blustak/go-avorion-trader/internal/database"
	"github.com/joho/godotenv"
	_ "github.com/mattn/go-sqlite3"
)

func main() {
	godotenv.Load()
	dbString, ok := os.LookupEnv("DB_URL")
	if !ok {
		panic("Couldn't find environment variable DB_URL")
	}
	db, err := sql.Open("sqlite3", dbString)
	if err != nil {
		panic(fmt.Sprintf("error opening database: %v", err))
	}
	progState := commands.State{
		Db: database.New(db),
	}
    l := slog.Default()

	cmds := commands.Default(l)
	if len(os.Args) < 2 {
		panic("not enough args")
	}
	cmd, ok := cmds[os.Args[1]]
	if !ok {
		panic(fmt.Sprintf("command %s not found", os.Args[1]))
	}
	cmd.Do(&progState)
}
