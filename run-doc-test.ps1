cd X:\!PROGECT\pinboard-ai\backend
npx node --test test/documentation-integrity.test.js 2>&1 | Tee-Object -Variable output
$output | Select-String "(fail|AssertionError|chronology)" | Select-Object -First 30