import {GlassNav} from './GlassNav'
import React from 'react'
import {renderToString} from 'react-dom/server'
import {GlassButton,GlassCard,GlassTabs} from './liquid-glass'
import {Switch} from './liquid-glass/controls/Switch'
const html=renderToString(<GlassCard><GlassNav items={[{href:'/',label:'首页'}]} label="导航" current="/"/><GlassButton>记一笔</GlassButton><GlassTabs options={[{value:'d',label:'按日'},{value:'m',label:'按月'}]} aria-label="周期" value="d" onValueChange={()=>{}}/><Switch label="提醒" checked={false} onChange={()=>{}}/></GlassCard>)
for(const label of ['首页','记一笔','按日','按月','提醒']) if(!html.includes(label))throw Error(label)
console.log(html.length)
