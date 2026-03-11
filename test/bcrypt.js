var bcrypt = require('bcryptjs');
var salt = bcrypt.genSaltSync(10);
var hash = bcrypt.hashSync("tesse", salt);

console.log(bcrypt.compareSync("tesse", hash));
console.log(hash);