<?php
/**
 * Seeds the TaskSync database with a few example tasks.
 *
 * Usage: php seed.php
 */

declare(strict_types=1);

require __DIR__ . '/lib/db.php';

$count = (int) db()->query('SELECT COUNT(*) FROM tasks')->fetchColumn();
if ($count > 0) {
    fwrite(STDOUT, "tasks.db already contains {$count} task(s); nothing to do.\n");
    exit(0);
}

$now = (int) round(microtime(true) * 1000);
$day = 86_400_000;

$examples = [
    ['id' => 'seed-1', 'title' => 'Buy groceries', 'notes' => 'Milk, eggs, coffee', 'done' => 0, 'age' => 3 * $day],
    ['id' => 'seed-2', 'title' => 'Fix the sync bug', 'notes' => 'Deleted tasks reappear after syncing from another device.', 'done' => 0, 'age' => 2 * $day],
    ['id' => 'seed-3', 'title' => 'Call the bank', 'notes' => '', 'done' => 1, 'age' => $day],
    ['id' => 'seed-4', 'title' => 'Plan the weekend hike', 'notes' => 'Check the weather first.', 'done' => 0, 'age' => 3_600_000],
    ['id' => 'seed-5', 'title' => 'Reply to Sam', 'notes' => 'About Thursday.', 'done' => 0, 'age' => 600_000],
];

$stmt = db()->prepare(
    'INSERT INTO tasks (id, title, notes, done, updated_at, created_at) VALUES (?, ?, ?, ?, ?, ?)'
);
foreach ($examples as $task) {
    $stmt->execute([
        $task['id'],
        $task['title'],
        $task['notes'],
        (int) $task['done'],
        $now - $task['age'],
        $now - $task['age'] - 60_000,
    ]);
}

fwrite(STDOUT, 'Inserted ' . count($examples) . " example tasks.\n");
