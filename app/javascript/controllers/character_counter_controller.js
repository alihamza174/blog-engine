import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "counter"]
  static values = {
    max: { type: Number, default: 500 },
    min: { type: Number, default: 10 }
  }

  connect() {    
    this.inputTarget.addEventListener('trix-change', () => {
      this.updateCounter()
    })
  }

  updateCounter() {
    const text = this.inputTarget.value.toString().trim()
    const length = text.length
    this.counterTarget.textContent = `${length} / ${this.maxValue} characters`
  }
}
