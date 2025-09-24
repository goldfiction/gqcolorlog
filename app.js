var chalk, filterederror;

chalk = require("chalk");

this.logging = {};

this.logging.log = console.log;

this.logging.colorlog = function(msg) {
  return console.log(chalk.green.bold(msg));
};

filterederror = function(e, filter) {
  var arr, filtermsg, i, j, len, results;
  filtermsg = filter || "node_module";
  arr = e.stack.toString().split('\n');
//console.log arr
  results = [];
  for (j = 0, len = arr.length; j < len; j++) {
    i = arr[j];
    if (!i.includes(filtermsg)) {
      results.push(console.log(chalk.blue.bold(i)));
    } else {
      results.push(void 0);
    }
  }
  return results;
};

//chalk.reset()
this.logging.filterederror = filterederror;

this.logging.error = function(e, option) {
  option = option || {};
  option.filter = option.filter || "node_module";
  //console.log(chalk.red.bold("ERROR: "+e.message))
  console.log(chalk.red.bold("ERROR: " + e.stack));
  if (option.displayFilteredError) {
    return filterederror(e, option.filter);
  }
};

//chalk.reset()
this.logging.warning = function(message) {
  return console.log(chalk.yellow.bold("WARN: " + message));
};

//chalk.reset()
this.logging.reset = chalk.reset;
