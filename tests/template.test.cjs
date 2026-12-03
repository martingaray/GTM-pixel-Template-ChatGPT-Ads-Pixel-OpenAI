const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const tpl = fs.readFileSync(require('node:path').join(__dirname, '../template.tpl'), 'utf8');
const section = name => tpl.split(`___${name}___`)[1].split(/\n___/)[0].trim();
const code = section('SANDBOXED_JS_FOR_WEB_TEMPLATE');
function run(overrides = {}, options = {}) {
  const result = { calls: [], injections: [], success: 0, failure: 0, globals: 0 };
  let queue = options.loaded ? (...args) => result.calls.push(args) : undefined;
  const api = {
    getContainerVersion: () => options.preview ? {previewMode: true} : {},
    copyFromWindow: () => { result.globals++; return queue; },
    createArgumentsQueue: () => { result.globals++; queue = (...args) => result.calls.push(args); return queue; },
    callInWindow: (path, ...args) => { result.globals++; queue(...args); },
    injectScript: (url, success, failure, token) => { result.injections.push({url, token}); options.loadFailure ? failure() : success(); },
    logToConsole: () => {}, makeInteger: Number, makeString: String
  };
  const data = { pixelId: 'px_example', measurementAllowed: true, sendEvent: true, eventName: 'order_created', amount: '4200', currency: 'ARS', ...overrides,
    gtmOnSuccess: () => result.success++, gtmOnFailure: () => result.failure++ };
  vm.runInNewContext('(function(){' + code + '\n})()', { data, require: name => { assert.ok(name in api, `Unexpected API: ${name}`); return api[name]; } });
  return JSON.parse(JSON.stringify(result));
}
test('template JSON sections parse and SDK permissions remain narrow', () => {
  const info = JSON.parse(section('INFO'));
  assert.match(info.displayName, /CookingMetrics/);
  assert.equal(info.brand, undefined);
  assert.ok(JSON.parse(section('TEMPLATE_PARAMETERS'))[0].subParams.some(p => p.name === 'measurementAllowed'));
  const permissions = JSON.parse(section('WEB_PERMISSIONS'));
  assert.deepEqual(permissions.map(p => p.instance.key.publicId).sort(), ['access_globals','inject_script','logging','read_container_data']);
  const injection = permissions.find(p => p.instance.key.publicId === 'inject_script');
  assert.deepEqual(injection.instance.param[0].value.listItem, [{type: 1, string: 'https://bzrcdn.openai.com/sdk/oaiq.min.js'}]);
});
for (const allowed of [undefined, null, false, '', 'true', 'false', 1]) {
  test(`authorization blocks ${JSON.stringify(allowed)} without SDK or queue access`, () => {
    const r = run({measurementAllowed: allowed});
    assert.deepEqual(r, {calls: [], injections: [], success: 1, failure: 0, globals: 0});
  });
}
for (const invalid of [{pixelId: ''}, {pixelId: '  '}, {eventName: 'purchase'}, {eventName: 'custom', customEventName: ''}, {amount: '42.5'}, {currency: ''}, {currency: 'AR'}, {optOut: 'yes'}, {contents: [{quantity: '-1'}]}, {contents: [{amount: '10', currency: 'BAD!'}]}]) {
  test(`invalid configuration fails before init: ${JSON.stringify(invalid)}`, () => {
    const r = run(invalid);
    assert.deepEqual(r, {calls: [], injections: [], success: 0, failure: 1, globals: 0});
  });
}
test('conversion preserves amount, event ID, opt_out and content mapping', () => {
  const r = run({eventId: 'example-order-001', optOut: true, contents: [{id: 'demo-sku', quantity: '2', amount: '2100', currency: 'ARS'}]});
  assert.deepEqual(r.calls, [['init', {pixelId: 'px_example'}], ['measure', 'order_created', {type: 'contents', amount: 4200, currency: 'ARS', contents: [{id: 'demo-sku', quantity: 2, amount: 2100, currency: 'ARS'}]}, {event_id: 'example-order-001', opt_out: true}]]);
  assert.equal(r.success, 1);
  assert.equal(r.injections[0].url, 'https://bzrcdn.openai.com/sdk/oaiq.min.js');
});
test('base tag initializes only and preview enables debug', () => {
  const r = run({sendEvent: false}, {preview: true});
  assert.deepEqual(r.calls, [['init', {pixelId: 'px_example', debug: true}]]);
});
test('existing SDK function receives commands', () => {
  const r = run({}, {loaded: true});
  assert.equal(r.calls.length, 2);
  assert.equal(r.success, 1);
});
test('SDK failure reports failure without success', () => {
  const r = run({}, {loadFailure: true});
  assert.equal(r.failure, 1); assert.equal(r.success, 0);
});
for (const [event, type] of Object.entries({page_viewed:'contents',contents_viewed:'contents',items_added:'contents',checkout_started:'contents',order_created:'contents',lead_created:'customer_action',registration_completed:'customer_action',appointment_scheduled:'customer_action',trial_started:'plan_enrollment',subscription_created:'plan_enrollment',custom:'custom'})) {
  test(`event ${event} preserves upstream type ${type}`, () => {
    const r = run({eventName: event, customEventName: 'example_action'});
    assert.equal(r.calls[1][2].type, type);
    if (event === 'custom') assert.equal(r.calls[1][3].custom_event_name, 'example_action');
  });
}
test('denial and invalid configuration do not call an already loaded SDK', () => {
  for (const override of [{measurementAllowed: false}, {optOut: 'invalid'}]) {
    const r = run(override, {loaded: true});
    assert.deepEqual(r.calls, []);
    assert.deepEqual(r.injections, []);
    assert.equal(r.globals, 0);
  }
});
test('existing zipCode parameter maps to documented postal_code', () => {
  const r = run({zipCode: 'C1000', country: 'AR'});
  assert.deepEqual(r.calls[0][1].user, {country: 'AR', postal_code: 'C1000'});
});
