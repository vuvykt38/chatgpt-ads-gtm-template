const calls = [];
const loads = [];
const bootstrapCommands = [];
let globals;
let stored;
let outcomes = [];
mock('templateStorage', { getItem: () => stored, setItem: (key, value) => { stored = value; } });
mock('copyFromWindow', () => globals);
mock('createArgumentsQueue', (fn, queue) => {
  assertThat(fn).isEqualTo('oaiq');
  assertThat(queue).isEqualTo('oaiq.q');
  globals = (verb, decision) => bootstrapCommands.push([verb, decision]);
  return globals;
});
mock('callInWindow', (path, a, b, c, d, e) => {
  assertThat(path).isEqualTo('oaiq');
  assertThat(typeof globals).isEqualTo('function');
  calls.push([a, b, c, d, e]);
});
mock('injectScript', (url, success, failure) => {
  assertThat(url).isEqualTo('https://bzrcdn.openai.com/sdk/oaiq.min.js');
  loads.push({ success: success, failure: failure });
});
function execute(input) {
  const result = [];
  input.gtmOnSuccess = () => result.push(true);
  input.gtmOnFailure = () => result.push(false);
  outcomes.push(result);
  runCode(input);
  return result;
}
function init(id, consent) {
  return execute({ action: 'initialize', pixelId: id, consent: consent, matchingDisabled: true });
}
function send(name, values) {
  const fields = values || {};
  fields.action = 'event';
  fields.pixelId = fields.pixelId || '101';
  fields.eventName = name;
  return execute(fields);
}
function consent(setting) { return execute({ action: 'consent', consent: setting }); }
function start() {
  init('101', 'grant');
  loads[0].success();
}
