#!/bin/sh
# waybar custom/taskdog: name of the in-progress task, else the open-task count.
# Class "overdue" when an open task is past its deadline, "active" while one is in
# progress. Empty text (= module hidden) when nothing is open or the server is down.
#
# Reads taskdog-server's REST API directly (curl, ~15 ms) instead of the `taskdog`
# CLI (~0.3 s of Python startup per call). The address is the one the packaged
# taskdog-server.service listens on (--host 127.0.0.1 --port 8000).
url=http://127.0.0.1:8000/api/v1/tasks

json=$(curl -sf -m 3 "$url" 2>/dev/null) || { echo '{"text":""}'; exit 0; }

# Deadlines are local times without a zone ("2026-12-14T18:30:00"), so compare
# them as strings against local "now" in the same format.
printf '%s' "$json" | jq -c '
  (now | strflocaltime("%Y-%m-%dT%H:%M:%S")) as $now
  | [.tasks[] | select(.is_finished | not)] as $open
  | ([$open[] | select(.status == "IN_PROGRESS")][0].name // "") as $a
  | ([$open[] | select(.deadline != null and .deadline < $now)] | length) as $o
  | ($open | length) as $n
  | if $n == 0 then {text: ""} else
    {text: ("󰄲 " + (if $a != "" then $a else ($n | tostring) end)),
     tooltip: ((if $a != "" then "In progress: \($a)\n" else "" end) + "\($n) open, \($o) overdue\nClick: taskdog tui"),
     class: (if $o > 0 then "overdue" elif $a != "" then "active" else "pending" end)}
    end' 2>/dev/null || echo '{"text":""}'
