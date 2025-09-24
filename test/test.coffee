assert=require 'assert'
l=require("../app.coffee").logging

# dummy test for code integrity
it "should be able to run",(done)->
  done()

it "should be able to log",(done)->
  l.log "test 1"
  done()

it "should be able to warning log",(done)->
  l.warning "warning"
  done()

it "should be able to error log",(done)->
  try
    abc.dothis()
  catch e
    l.error e
    done()

it "should be able to display filtered error log",(done)->
  try
    abc.dothis()
  catch e
    l.filterederror e
    done()

it "should be able to reset colors",(done)->
  l.reset()
  done()