chalk=require "chalk"

@logging={}

@logging.log=console.log

@logging.colorlog=(msg)->
  console.log(chalk.green.bold(msg))

filterederror=(e,filter)->
  filtermsg=filter||"node_module"
  arr=e.stack.toString().split('\n')
  #console.log arr
  for i in arr
    if !i.includes(filtermsg)
      console.log(chalk.blue.bold(i))
  #chalk.reset()

@logging.filterederror=filterederror

@logging.error=(e,option)->
  option=option||{}
  option.filter=option.filter||"node_module"
  #console.log(chalk.red.bold("ERROR: "+e.message))
  console.log(chalk.red.bold("ERROR: "+e.stack))
  if option.displayFilteredError
    filterederror(e,option.filter)
  #chalk.reset()

@logging.warning=(message)->
  console.log(chalk.yellow.bold("WARN: "+message))
  #chalk.reset()

@logging.reset=chalk.reset