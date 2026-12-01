const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '../..');
const read = (relative) => fs.readFileSync(path.join(root, relative), 'utf8');
const helper = read('backend/test/lib/assert-disposable-postgres.sh');
const workflow = read('.github/workflows/atomic-payment-integration.yml');
const scripts = [
  'auth-recovery-concurrency.sh',
  'credit-concurrency.sh',
  'payment-deletion-receipt-race-concurrency.sh',
  'email-verification-concurrency.sh',
  'generation-concurrency.sh',
  'password-reset-issuance-concurrency.sh',
  'pinterest-oauth-concurrency.sh',
  'pinterest-publication-concurrency.sh',
  'pinterest-schedule-claim-concurrency.sh',
  'subscription-concurrency.sh',
];

test('shared guard requires explicit opt-in and a local disposable database', () => {
  assert.match(helper, /PINPOSY_ALLOW_DISPOSABLE_DB_TESTS/);
  assert.match(helper, /PGHOST/);
  assert.match(helper, /localhost\|127\.0\.0\.1\|::1/);
  assert.match(helper, /pinposy_verify_/);
  assert.match(helper, /current_database\(\)/);
  assert.match(helper, /host\(inet_server_addr\(\)\)/);
  assert.match(helper, /PINPOSY_ALLOW_DOCKER_BRIDGE/);
  assert.ok(helper.includes('^172\\.([0-9]{1,2})\\.([0-9]{1,3})\\.([0-9]{1,3})'));
  assert.ok(helper.includes('10#$second >= 16 && 10#$second <= 31'));
  assert.ok(workflow.includes('PINPOSY_ALLOW_DOCKER_BRIDGE: "1"'));
  assert.match(helper, /psql_base=\(psql .* -h "\$PGHOST" .* -d "\$PGDATABASE"\)/);
  assert.match(helper, /mktemp -d/);
  assert.match(helper, /stop_test_children\(\)/);
});

test('all ten concurrency scripts use the shared target guard and isolated cleanup', () => {
  assert.equal(scripts.length, 10);
  assert.equal(new Set(scripts).size, scripts.length, 'concurrency script list must not contain duplicates');
  for (const filename of scripts) {
    const script = read(path.join('backend/test', filename));
    assert.match(script, /source "\$\(dirname "\$\{BASH_SOURCE\[0\]\}"\)\/lib\/assert-disposable-postgres\.sh"/, filename);
    assert.match(script, /trap cleanup EXIT/, filename);
    assert.match(script, /stop_test_children/, filename);
    assert.match(script, /cleanup_test_tmp_dir/, filename);
    assert.doesNotMatch(script, /PGHOST:=localhost|PGDATABASE:=pinposy_test/, filename);
    assert.doesNotMatch(script, /\/tmp\/(?!pinposy-concurrency\.)/, filename);
  }
});


test('payment/deletion race test proves four isolated lock orders with the real acceptance RPC', () => {
  const script = read('backend/test/payment-deletion-receipt-race-concurrency.sh');
  assert.match(script, /public\.request_account_deletion/);
  assert.match(script, /password_reauth', \$TOKEN_VERSION/);
  assert.equal((script.match(/select public\.request_account_deletion\([^;]*password_reauth[^;]*TOKEN_VERSION/g) || []).length, 4);
  for (const caseName of [
    'run_credit_payment_first',
    'run_credit_deletion_first',
    'run_subscription_payment_first',
    'run_subscription_deletion_first',
  ]) assert.match(script, new RegExp(caseName));
  assert.match(script, /credit_paid_purchase_with_receipt/);
  assert.match(script, /activate_paid_subscription_with_receipt/);
  assert.match(script, /account_deletion_jobs/);
  assert.match(script, /account_deletion_events/);
  assert.match(script, /request_accepted/);
  assert.match(script, /v_event_count <> 1/);
  assert.match(script, /v_job_count <> 1/);
  assert.match(script, /v_user\.token_version <> 1/);
  assert.match(script, /v_request_version <> v_user\.token_version/);
  assert.match(script, /v_user\.credits_balance <> 105/);
  assert.match(script, /v_user\.credits_balance <> 5/);
  assert.match(script, /v_ledger_count <> 1/);
  assert.match(script, /v_ledger_count <> 0/);
  assert.match(script, /v_sub\.status <> 'success'/);
  assert.match(script, /v_sub\.status <> 'canceled'/);
  assert.match(script, /v_user\.tariff_plan <> 'pro'/);
  assert.match(script, /v_user\.tariff_plan <> 'none'/);
  assert.match(script, /withheld_account_lifecycle/);
  assert.match(script, /trap cleanup EXIT/);
  assert.match(script, /stop_test_children/);
  assert.match(script, /cleanup_test_tmp_dir/);
  assert.doesNotMatch(script, /delete from public\.account_deletion_requests/i);
});


test('CI workflow routes concurrency tests through a unique disposable clone', () => {
  const workflow = read('.github/workflows/atomic-payment-integration.yml');
  const runner = read('backend/test/run-disposable-concurrency-suite.sh');
  assert.ok(workflow.includes('bash backend/test/run-disposable-concurrency-suite.sh'));
  for (const filename of scripts) {
    assert.equal(workflow.includes('bash backend/test/' + filename), false, filename);
    assert.equal(runner.includes(filename), true, filename);
  }
  assert.ok(runner.includes('pinposy_verify_${GITHUB_RUN_ID}_${GITHUB_RUN_ATTEMPT}'));
  assert.ok(runner.includes('PINPOSY_ALLOW_DISPOSABLE_DB_TESTS=1'));
  assert.ok(runner.includes('-T pinposy_test'));
  assert.ok(runner.includes('dropdb --if-exists --force'));
  assert.ok(runner.includes('createdb -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" --maintenance-db=postgres -T pinposy_test "$PGDATABASE"'));
  assert.ok(runner.includes('dropdb --if-exists --force -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" --maintenance-db=postgres "$PGDATABASE"'));
  assert.match(runner, /dropdb .*--maintenance-db=postgres/);
  assert.doesNotMatch(runner, /createdb .* -d postgres/);
  assert.doesNotMatch(runner, /dropdb .* -d postgres/);
  assert.ok(runner.includes('export PGDATABASE="pinposy_verify_${GITHUB_RUN_ID}_${GITHUB_RUN_ATTEMPT}"'));
  assert.ok(runner.includes('if [[ "$created" == "1" ]]; then'));
  assert.doesNotMatch(runner, /dropdb .*pinposy_test/);
  assert.ok(runner.includes('trap cleanup EXIT'));
  assert.ok(runner.includes('127.0.0.1|localhost|::1'));
});
));
  assert.ok(helper.includes('10#$second >= 16 && 10#$second <= 31'));
  assert.ok(workflow.includes('PINPOSY_ALLOW_DOCKER_BRIDGE: "1"'));
  assert.match(helper, /psql_base=\(psql .* -h "\$PGHOST" .* -d "\$PGDATABASE"\)/);
  assert.match(helper, /mktemp -d/);
  assert.match(helper, /stop_test_children\(\)/);
});

test('all ten concurrency scripts use the shared target guard and isolated cleanup', () => {
  assert.equal(scripts.length, 10);
  assert.equal(new Set(scripts).size, scripts.length, 'concurrency script list must not contain duplicates');
  for (const filename of scripts) {
    const script = read(path.join('backend/test', filename));
    assert.match(script, /source "\$\(dirname "\$\{BASH_SOURCE\[0\]\}"\)\/lib\/assert-disposable-postgres\.sh"/, filename);
    assert.match(script, /trap cleanup EXIT/, filename);
    assert.match(script, /stop_test_children/, filename);
    assert.match(script, /cleanup_test_tmp_dir/, filename);
    assert.doesNotMatch(script, /PGHOST:=localhost|PGDATABASE:=pinposy_test/, filename);
    assert.doesNotMatch(script, /\/tmp\/(?!pinposy-concurrency\.)/, filename);
  }
});


test('payment/deletion race test proves four isolated lock orders with the real acceptance RPC', () => {
  const script = read('backend/test/payment-deletion-receipt-race-concurrency.sh');
  assert.match(script, /public\.request_account_deletion/);
  assert.match(script, /password_reauth', \$TOKEN_VERSION/);
  assert.equal((script.match(/select public\.request_account_deletion\([^;]*password_reauth[^;]*TOKEN_VERSION/g) || []).length, 4);
  for (const caseName of [
    'run_credit_payment_first',
    'run_credit_deletion_first',
    'run_subscription_payment_first',
    'run_subscription_deletion_first',
  ]) assert.match(script, new RegExp(caseName));
  assert.match(script, /credit_paid_purchase_with_receipt/);
  assert.match(script, /activate_paid_subscription_with_receipt/);
  assert.match(script, /account_deletion_jobs/);
  assert.match(script, /account_deletion_events/);
  assert.match(script, /request_accepted/);
  assert.match(script, /v_event_count <> 1/);
  assert.match(script, /v_job_count <> 1/);
  assert.match(script, /v_user\.token_version <> 1/);
  assert.match(script, /v_request_version <> v_user\.token_version/);
  assert.match(script, /v_user\.credits_balance <> 105/);
  assert.match(script, /v_user\.credits_balance <> 5/);
  assert.match(script, /v_ledger_count <> 1/);
  assert.match(script, /v_ledger_count <> 0/);
  assert.match(script, /v_sub\.status <> 'success'/);
  assert.match(script, /v_sub\.status <> 'canceled'/);
  assert.match(script, /v_user\.tariff_plan <> 'pro'/);
  assert.match(script, /v_user\.tariff_plan <> 'none'/);
  assert.match(script, /withheld_account_lifecycle/);
  assert.match(script, /trap cleanup EXIT/);
  assert.match(script, /stop_test_children/);
  assert.match(script, /cleanup_test_tmp_dir/);
  assert.doesNotMatch(script, /delete from public\.account_deletion_requests/i);
});


test('CI workflow routes concurrency tests through a unique disposable clone', () => {
  const workflow = read('.github/workflows/atomic-payment-integration.yml');
  const runner = read('backend/test/run-disposable-concurrency-suite.sh');
  assert.ok(workflow.includes('bash backend/test/run-disposable-concurrency-suite.sh'));
  for (const filename of scripts) {
    assert.equal(workflow.includes('bash backend/test/' + filename), false, filename);
    assert.equal(runner.includes(filename), true, filename);
  }
  assert.ok(runner.includes('pinposy_verify_${GITHUB_RUN_ID}_${GITHUB_RUN_ATTEMPT}'));
  assert.ok(runner.includes('PINPOSY_ALLOW_DISPOSABLE_DB_TESTS=1'));
  assert.ok(runner.includes('-T pinposy_test'));
  assert.ok(runner.includes('dropdb --if-exists --force'));
  assert.ok(runner.includes('createdb -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" --maintenance-db=postgres -T pinposy_test "$PGDATABASE"'));
  assert.ok(runner.includes('dropdb --if-exists --force -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" --maintenance-db=postgres "$PGDATABASE"'));
  assert.match(runner, /dropdb .*--maintenance-db=postgres/);
  assert.doesNotMatch(runner, /createdb .* -d postgres/);
  assert.doesNotMatch(runner, /dropdb .* -d postgres/);
  assert.ok(runner.includes('export PGDATABASE="pinposy_verify_${GITHUB_RUN_ID}_${GITHUB_RUN_ATTEMPT}"'));
  assert.ok(runner.includes('if [[ "$created" == "1" ]]; then'));
  assert.doesNotMatch(runner, /dropdb .*pinposy_test/);
  assert.ok(runner.includes('trap cleanup EXIT'));
  assert.ok(runner.includes('127.0.0.1|localhost|::1'));
});
