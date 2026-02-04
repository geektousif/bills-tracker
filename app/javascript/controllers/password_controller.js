import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["password", "passwordConfirmation", "message"];

  connect() {
    this.allValid = false;
  }

  checkMatch() {
    const password = this.passwordTarget.value;
    const confirmation = this.passwordConfirmationTarget.value;

    if (confirmation === "") {
      this.messageTarget.textContent = "";
      this.allValid = false;
    } else if (password === confirmation) {
      this.messageTarget.textContent = "✅ Passwords match";
      this.messageTarget.style.color = "green";
      this.allValid = true;
    } else {
      this.messageTarget.textContent = "❌ Passwords do not match";
      this.messageTarget.style.color = "red";
      this.allValid = false;
    }
  }

  submit(event) {
    if (!this.allValid) {
      event.preventDefault();
      console.log("passwords do not match");
    }
  }
}
