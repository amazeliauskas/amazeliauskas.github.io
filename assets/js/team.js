// Team page: open a thesis abstract from its title, close it with ×, Esc or a click outside.
document.querySelectorAll("[data-thesis]").forEach((trigger) => {
  const dialog = document.getElementById(trigger.dataset.thesis);
  trigger.addEventListener("click", () => dialog.showModal());
  dialog.addEventListener("click", (event) => {
    if (event.target === dialog) dialog.close();
  });
});
