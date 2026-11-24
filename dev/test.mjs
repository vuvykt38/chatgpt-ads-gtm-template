import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import vm from 'node:vm';
const read = name => readFileSync(new URL(name, import.meta.url), 'utf8');
const exported = read('../template.tpl');
const tag = exported.split('___SANDBOXED_JS_FOR_WEB_TEMPLATE___\n')[1].split('\n___WEB_PERMISSIONS___')[0].trim();
const setup = read('test-setup.js');
const scenarios = JSON.parse(read('scenarios.json'));
const normalize = value => JSON.stringify(value);
test('export includes exact implementation and test scenarios', () => {
 assert.equal(tag, read('tag.js').trim());
 for (const [name] of scenarios) assert.ok(exported.includes('- name: ' + name));
});
for (const [name, code] of scenarios) test(name, () => {
 const apis = {
  Math, Object, getType: value => Array.isArray(value) ? 'array' : value === null ? 'null' : typeof value,
  makeNumber: Number, makeString: String, logToConsole: () => {},
 };
 const context = vm.createContext({
  mock: (name, value) => { apis[name] = value; },
  assertThat: value => ({
   isEqualTo: expected => assert.equal(normalize(value), normalize(expected)),
   isTrue: () => assert.equal(value, true),
   isFalse: () => assert.equal(value, false),
  }),
  require: name => { assert.ok(name in apis, name); return apis[name]; },
  runCode: data => { context.data = data; vm.runInContext('(function(data){' + tag + '\n})(data)', context); },
 });
 vm.runInContext(setup + '\n' + code, context);
});
