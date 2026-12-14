<?php
/**
 * TaskSync server.
 *
 * A small JSON API in front of a SQLite database. Run it with PHP's
 * built-in server from the server/ directory:
 *
 *     php -S 127.0.0.1:8080 public/index.php
 *
 * Routes:
 *     GET    /health        liveness check
 *     GET    /tasks         all tasks, oldest first
 *     POST   /tasks         create; 409 if the id already exists
 *     GET    /tasks/{id}    one task, or 404
 *     PUT    /tasks/{id}    replace the task with this id (upsert)
 *     DELETE /tasks/{id}    hard delete; there is no tombstone
 */

declare(strict_types=1);

require __DIR__ . '/../lib/db.php';

const ID_PATTERN = '/^[A-Za-z0-9-]+$/';

function respond(int $status, array $payload)
{
    http_response_code($status);
    header('Content-Type: application/json');
    echo json_encode($payload, JSON_UNESCAPED_SLASHES);
    exit;
}

function json_body(): array
{
    $data = json_decode(file_get_contents('php://input') ?: '', true);
    if (!is_array($data)) {
        respond(400, ['error' => 'request body must be a JSON object']);
    }
    return $data;
}

/**
 * Validate a task payload.
 *
 * Only the id and the title are required. Timestamps are taken from the
 * client as-is: the server does not stamp or adjust them.
 */
function validate_task(array $data, ?string $urlId = null): array
{
    $id = $data['id'] ?? null;
    if (!is_string($id) || !preg_match(ID_PATTERN, $id)) {
        respond(400, ['error' => 'id must be a non-empty string']);
    }
    if ($urlId !== null && $urlId !== $id) {
        respond(409, ['error' => 'id in body does not match id in path']);
    }
    $title = $data['title'] ?? null;
    if (!is_string($title) || trim($title) === '') {
        respond(400, ['error' => 'title is required']);
    }
    return [
        'id' => $id,
        'title' => $title,
        'notes' => is_string($data['notes'] ?? null) ? $data['notes'] : '',
        'done' => !empty($data['done']),
        'updated_at' => (int) ($data['updated_at'] ?? 0),
        'created_at' => (int) ($data['created_at'] ?? 0),
    ];
}

function format_task(array $row): array
{
    return [
        'id' => $row['id'],
        'title' => $row['title'],
        'notes' => $row['notes'],
        'done' => (bool) $row['done'],
        'updated_at' => (int) $row['updated_at'],
        'created_at' => (int) $row['created_at'],
    ];
}

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
$path = rawurldecode(parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/');

if ($path === '/health' && $method === 'GET') {
    respond(200, ['status' => 'ok']);
}

if ($path === '/tasks') {
    if ($method === 'GET') {
        $rows = db()->query('SELECT * FROM tasks ORDER BY created_at, id')->fetchAll();
        respond(200, ['tasks' => array_map('format_task', $rows)]);
    }
    if ($method === 'POST') {
        $task = validate_task(json_body());
        $stmt = db()->prepare('SELECT 1 FROM tasks WHERE id = ?');
        $stmt->execute([$task['id']]);
        if ($stmt->fetch()) {
            respond(409, ['error' => 'a task with this id already exists']);
        }
        db()->prepare(
            'INSERT INTO tasks (id, title, notes, done, updated_at, created_at)
             VALUES (?, ?, ?, ?, ?, ?)'
        )->execute([
            $task['id'], $task['title'], $task['notes'], (int) $task['done'],
            $task['updated_at'], $task['created_at'],
        ]);
        respond(201, format_task($task));
    }
}

if (preg_match('#^/tasks/([^/]+)$#', $path, $matches) === 1) {
    $id = $matches[1];
    $stmt = db()->prepare('SELECT * FROM tasks WHERE id = ?');
    $stmt->execute([$id]);
    $existing = $stmt->fetch();

    if ($method === 'GET') {
        if (!$existing) {
            respond(404, ['error' => 'no such task']);
        }
        respond(200, format_task($existing));
    }
    if ($method === 'PUT') {
        $task = validate_task(json_body(), $id);
        // PUT replaces the stored task with this id. If the id is not
        // known, it is inserted — a deleted task can come back through
        // a PUT from any device that still has a copy of it.
        db()->prepare(
            'INSERT INTO tasks (id, title, notes, done, updated_at, created_at)
             VALUES (?, ?, ?, ?, ?, ?)
             ON CONFLICT(id) DO UPDATE SET
                title = excluded.title,
                notes = excluded.notes,
                done = excluded.done,
                updated_at = excluded.updated_at'
        )->execute([
            $task['id'], $task['title'], $task['notes'], (int) $task['done'],
            $task['updated_at'], $task['created_at'],
        ]);
        respond(200, format_task($task));
    }
    if ($method === 'DELETE') {
        // Hard delete: the row is gone. There is no tombstone, so other
        // devices learn about the deletion only by noticing the task is
        // missing from a full list.
        db()->prepare('DELETE FROM tasks WHERE id = ?')->execute([$id]);
        respond(200, ['deleted' => $id]);
    }
}

respond(404, ['error' => 'not found']);
