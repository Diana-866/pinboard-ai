cd X:\!PROGECT\pinboard-ai\backend
npx node --test 2>&1 | Tee-Object -Variable output
$output | Select-String "(tests|pass|fail|skipped)" | Select-Object -Last 10