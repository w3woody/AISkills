# TaskSync server

A small JSON API in front of a SQLite database (`data/tasks.db`), written
for the TaskSync iOS test fixture. Requires PHP 8+ with `pdo_sqlite`.

## Run

    cd server
    php -S 127.0.0.1:8080 public/index.php

The built-in server is single-threaded by default. For multi-client
testing, give it workers:

    PHP_CLI_SERVER_WORKERS=4 php -S 127.0.0.1:8080 public/index.php

The database is created on the first request. To reset, stop the server
and delete `data/tasks.db`.

## Seed data

    php seed.php

## Endpoints

| Method & path     | Behavior                                                    |
| ----------------- | ----------------------------------------------------------- |
| `GET /health`     | liveness check                                              |
| `GET /tasks`      | all tasks, oldest first                                     |
| `POST /tasks`     | create; 409 if the id already exists                        |
| `GET /tasks/{id}` | one task, or 404                                            |
| `PUT /tasks/{id}` | replace the task with this id; inserts it if unknown (a deleted task can come back) |
| `DELETE /tasks/{id}` | hard delete; no tombstone                                |

## Task JSON

    {
      "id": "…",
      "title": "…",
      "notes": "…",
      "done": false,
      "updated_at": 1730000000000,
      "created_at": 1730000000000
    }

Timestamps are milliseconds since the epoch and are taken from the client
as-is. There is no authentication.
