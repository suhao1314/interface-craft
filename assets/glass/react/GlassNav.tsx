"use client"
import {GlassButton, GlassCard} from './liquid-glass'

export function GlassNav({items, current, label}: {
  items: {href: string, label: string}[]
  current: string
  label: string
}) {
  return <GlassCard>
    <nav aria-label={label} className="flex flex-wrap justify-evenly gap-2">
      {items.map(item => <GlassButton asChild key={item.href}>
        <a href={item.href} aria-current={current === item.href ? 'page' : undefined}
           className="aria-[current=page]:underline">{item.label}</a>
      </GlassButton>)}
    </nav>
  </GlassCard>
}
