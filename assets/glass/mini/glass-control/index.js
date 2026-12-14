Component({
  properties: {
    kind: { type: String, value: 'card' },
    label: String, items: Array, selected: Number, value: String,
    checked: Boolean, disabled: Boolean, visible: Boolean, plain: Boolean
  },
  methods: {
    emitChange(event) {
      if (!this.data.disabled) this.triggerEvent('change', { value: event.detail.value })
    },
    choose(event) {
      const index = Number(event.currentTarget.dataset.index)
      if (!this.data.disabled && Number.isInteger(index) && index >= 0 && index < this.data.items.length) {
        this.triggerEvent('change', { value: index })
      }
    },
    action() { if (!this.data.disabled) this.triggerEvent('action') },
    cancel() { this.triggerEvent('cancel') },
    stopScroll() {}
  }
})
