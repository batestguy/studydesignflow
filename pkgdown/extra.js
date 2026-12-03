document.addEventListener("DOMContentLoaded", () => {
  for (const pre of document.querySelectorAll("main pre.r, main pre.docs-code")) {
    if (!pre.hasAttribute("tabindex")) pre.tabIndex = 0;
    pre.setAttribute("aria-label", "R code");
  }

  const overflowRegions = Array.from(document.querySelectorAll(
    "main table:not([tabindex]), main pre:not([tabindex])"
  ));
  const updateOverflowFocus = () => {
    for (const region of overflowRegions) {
      if (region.scrollWidth > region.clientWidth + 1) {
        region.tabIndex = 0;
      } else {
        region.removeAttribute("tabindex");
      }
    }
  };
  updateOverflowFocus();
  window.addEventListener("resize", updateOverflowFocus);

  if (!navigator.clipboard?.writeText) return;
  for (const pre of document.querySelectorAll("main pre.docs-code")) {
    const code = pre.querySelector("code");
    if (!code) continue;

    let panel = pre.closest(".docs-code-panel");
    if (!panel) {
      panel = document.createElement("div");
      panel.className = "docs-code-panel";
      pre.before(panel);
      panel.append(pre);
    }
    const toolbar = document.createElement("div");
    toolbar.className = "docs-code-toolbar";
    const label = document.createElement("span");
    label.textContent = "R";
    const button = document.createElement("button");
    button.type = "button";
    button.className = "docs-code-copy";
    button.textContent = "Copy code";
    const status = document.createElement("span");
    status.className = "docs-copy-status";
    status.setAttribute("role", "status");
    let reset;
    button.addEventListener("click", async () => {
      clearTimeout(reset);
      try {
        await navigator.clipboard.writeText(code.textContent);
        button.textContent = "Copied";
        status.textContent = "R code copied to clipboard.";
      } catch {
        const range = new Range();
        range.selectNodeContents(code);
        const selection = window.getSelection();
        selection.removeAllRanges();
        selection.addRange(range);
        pre.focus();
        button.textContent = "Copy selection";
        status.textContent = "R code selected. Use your keyboard to copy it.";
      }
      reset = setTimeout(() => {
        button.textContent = "Copy code";
        status.textContent = "";
      }, 2400);
    });

    toolbar.append(label, button);
    pre.before(toolbar);
    pre.after(status);
  }
});
