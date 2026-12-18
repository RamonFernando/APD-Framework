const test = require('node:test');
const assert = require('node:assert/strict');
const { doble, esPar } = require('./app.cjs');

test('doble duplica positivos, cero y negativos', () => {
  assert.equal(doble(2), 4);
  assert.equal(doble(-3), -6);
  assert.equal(doble(0), 0);
  assert.equal(doble(5), 10);
  assert.equal(doble(9007199254740993n), 18014398509481986n);
});

test('esPar distingue pares e impares de ambos signos e incluye cero', () => {
  assert.equal(esPar(-4), true);
  assert.equal(esPar(-3), false);
  assert.equal(esPar(0), true);
  assert.equal(esPar(5), false);
  assert.equal(esPar(6), true);
  assert.equal(esPar(9007199254740993n), false);
  assert.equal(esPar(-9007199254740994n), true);
});


test('doble y paridad para 201 enteros consecutivos', () => {
  for (let n = -100; n <= 100; ++n) {
    assert.equal(doble(n), 2 * n);
    assert.equal(esPar(n), Number.isInteger(n / 2));
  }
});
