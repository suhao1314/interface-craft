const assert = require('node:assert/strict')
let spec
global.Component = definition => {spec = definition}
require('./glass-control/index.js')
const events = []
const control = {...spec.methods, data:{items:['日','月']}, triggerEvent:(...args)=>events.push(args)}
for (const index of [1,-1,2]) control.choose({currentTarget:{dataset:{index}}})
for (const value of ['账单',true,false]) control.emitChange({detail:{value}})
control.action()
control.data.disabled = true
control.choose({currentTarget:{dataset:{index:0}}})
control.emitChange({detail:{value:'x'}})
control.action()
control.cancel()
assert.deepEqual(events,[...[1,'账单',true,false].map(value=>['change',{value}]),['action'],['cancel']])
