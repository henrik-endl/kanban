import { Controller } from "@hotwired/stimulus"
import Sortable from "kanban/sortablejs"

export default class extends Controller {
  static values = { group: String }

  connect() {
    this.sortable = Sortable.create(this.element, {
      group: this.groupValue,
      animation: 150,
      ghostClass: "kb:opacity-40",
      onEnd: this.move.bind(this)
    })
  }

  disconnect() {
    this.sortable.destroy()
  }

  async move({ item, from, to, oldIndex, newIndex }) {
    if (from === to && oldIndex === newIndex) return

    const body = new FormData()
    body.append("column_id", to.dataset.columnId)
    body.append("position", newIndex + 1)

    const response = await fetch(item.dataset.moveUrl, {
      method: "PATCH",
      body,
      headers: { "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content }
    })

    if (!response.ok) window.location.reload()
  }
}
