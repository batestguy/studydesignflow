(() => {
  window.frameElement?.setAttribute("title", "Study design builder");
  const editor = document.getElementById("rows");
  const template = document.getElementById("step-template");
  const fields = JSON.parse(document.getElementById("step-fields").dataset.values);
  const status = document.getElementById("editor-status");
  const build = document.getElementById("build");
  const connection = document.getElementById("connection");
  let nextId = 0;

  function describeRows() {
    [...editor.children].forEach((row, index) => {
      const heading = row.querySelector("h3");
      heading.textContent = index === 0 ? "Step 1 · Starting group" : "Step " + (index + 1);
      row.setAttribute("aria-labelledby", heading.id);
      row.querySelector(".remove").setAttribute("aria-label", "Remove step " + (index + 1));
    });
  }

  function showFields(row) {
    const type = row.querySelector('[data-field="step"]').value;
    for (const group of row.querySelectorAll("[data-group]")) {
      const available = fields[type].includes(group.dataset.group);
      group.hidden = !available;
      if (available && ["labels", "n", "from"].includes(group.dataset.group)) {
        group.lastElementChild.setAttribute("aria-describedby", "field-guide");
      }
    }
  }

  function markEdited() {
    const outdated = document.getElementById("outdated");
    if (outdated) outdated.hidden = false;
  }

  function addRow(values, first = false) {
    const row = template.content.firstElementChild.cloneNode(true);
    const id = "step-" + (++nextId);
    row.querySelector("h3").id = id + "-heading";
    for (const input of row.querySelectorAll("[data-field]")) {
      const key = input.dataset.field;
      input.id = id + "-" + key;
      input.previousElementSibling.htmlFor = input.id;
      if (Object.hasOwn(values, key)) input.value = values[key];
    }
    const type = row.querySelector('[data-field="step"]');
    if (first) {
      type.value = "start";
      type.disabled = true;
      row.querySelector(".remove").hidden = true;
    } else {
      type.querySelector('option[value="start"]').remove();
      type.value = values.step || "select";
    }
    row.querySelector(".step-options").open = Array.from(
      row.querySelectorAll(".step-options [data-field]"),
    ).some(input => input.value);
    showFields(row);
    editor.append(row);
    return row;
  }

  addRow({}, true);
  describeRows();

  document.getElementById("add-step").addEventListener("click", () => {
    const row = addRow({});
    describeRows();
    row.querySelector('[data-field="step"]').focus();
    status.textContent = "Added step " + editor.children.length + ".";
    markEdited();
  });

  editor.addEventListener("click", event => {
    if (!event.target.matches(".remove")) return;
    const row = event.target.closest(".step-row");
    const next = row.nextElementSibling || row.previousElementSibling;
    row.remove();
    describeRows();
    next.querySelector("h3").focus();
    status.textContent = "Step removed.";
    markEdited();
  });

  editor.addEventListener("change", event => {
    if (event.target.dataset.field === "step") showFields(event.target.closest(".step-row"));
  });
  editor.addEventListener("input", markEdited);

  for (const button of document.querySelectorAll(".example")) {
    button.addEventListener("click", () => {
      editor.replaceChildren();
      JSON.parse(button.dataset.values).forEach((values, index) => addRow(values, index === 0));
      describeRows();
      status.textContent = "Example loaded. Draw the diagram to see it.";
      markEdited();
    });
  }

  document.getElementById("builder-form").addEventListener("submit", event => {
    event.preventDefault();
    if (build.disabled) return;
    const rows = [...editor.children].map(row => Object.fromEntries(
      [...row.querySelectorAll("[data-field]")]
        .filter(input => !input.parentElement.hidden)
        .map(input => [input.dataset.field, input.value]),
    ));
    status.textContent = "Drawing the diagram.";
    Shiny.setInputValue("build_rows", JSON.stringify(rows), { priority: "event" });
  });

  function connected() {
    build.disabled = false;
    connection.hidden = true;
  }
  $(document).on("shiny:connected", connected);
  $(document).on("shiny:disconnected", () => {
    build.disabled = true;
    connection.textContent = "The builder disconnected. Reload to try again.";
    connection.hidden = false;
  });
  if (window.Shiny?.shinyapp?.isConnected()) connected();
})();
