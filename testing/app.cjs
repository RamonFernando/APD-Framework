exports.doble = n => n + n;
exports.esPar = n => typeof n === 'bigint' ? n % 2n === 0n : n % 2 === 0;
