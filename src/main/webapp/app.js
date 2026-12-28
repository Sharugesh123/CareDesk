const sections = {
  overview: ["Overview", "layout-dashboard", "admit", "Admit patient"],
  patients: ["Patients", "users", "patient", "Register patient"],
  admissions: ["Admissions", "bed-double", "admit", "Admit patient"],
  visits: ["Appointments", "calendar-days", "visit", "Book appointment"],
  staff: ["Staff", "stethoscope", "staff", "Add staff"],
  bills: ["Billing", "receipt-text", "bill", "Create bill"],
  medicines: ["Pharmacy", "pill", "medicine", "Add batch"],
};
let page = "overview";
const beds = Array.from("ABC", (w) =>
  Array.from({ length: 8 }, (_, i) => w + "0" + (i + 1)),
).flat();
const current = () => state.admissions.filter((a) => a.active);
const admin = () => state.role === "Admin";
const person = (id, group = "patients") =>
  state[group].find((p) => p.id == id)?.full_name || "Unknown";
const patientName = (id) =>
  `<div class="name">${avatar(person(id), id)}${esc(person(id))}</div>`;
const btn = (action, id, text) =>
  `<button class="link" data-do="${action}" data-id="${id}">${text}</button>`;
const tag = (s, c = "") => `<span class="tag ${c}">${s}</span>`;
const daysLeft = (m) =>
  Math.round((Date.parse(m.expiry) - Date.parse(day())) / 86400000);
function alertFor(m) {
  const n = daysLeft(m);
  if (n < 0) return tag("Expired", "bad");
  if (n <= 30) return tag(n === 0 ? "Expires today" : n + " days left", "warn");
  if (m.quantity <= 10) return tag("Low stock", "warn");
  return "";
}
function render() {
  if (!state.signedIn) {
    loginView();
    return;
  }
  const [title, , add, label] = sections[page];
  const allowed =
    state.role !== "Visitor" &&
    (admin() || !["staff", "medicine"].includes(add));
  const nav = Object.entries(sections)
    .map(
      ([key, [text, i]]) =>
        `<button data-page="${key}" class="${key === page ? "active" : ""}">${icon(i)}${text}</button>`,
    )
    .join("");
  $("#app").innerHTML =
    `<aside>${template("brand")}<nav>${nav}</nav><select id="section" aria-label="Section">${Object.entries(
      sections,
    )
      .map(
        ([k, [label]]) =>
          `<option value="${k}" ${k === page ? "selected" : ""}>${label}</option>`,
      )
      .join("")}</select>
 <div class="aside-bottom"><div class="demo"><b>${state.role === "Visitor" ? "Read-only demo" : "Practice mode"}</b><small>Fictional records only</small></div>
 <button data-logout>${icon("log-out")} Sign out</button></div></aside>
 <main><header class="row"><div class="inline hospital">${icon("hospital")}Hospital management</div>
 <div class="inline">
 <div class="inline">${avatar(state.role)}<b>${esc(state.role)}</b></div>
 <button class="mobile icon" aria-label="Sign out" data-logout>${icon("log-out")}</button></div></header>
 <div class="content"><div class="row intro"><div><h1>${page === "overview" ? "Hospital overview" : title}</h1>
 <p>${new Date(day() + "T12:00:00").toLocaleDateString("en-GB", { weekday: "long", day: "numeric", month: "long", year: "numeric" })}</p></div>
 ${allowed ? `<button class="primary" data-new="${add}">${icon("plus")}${label}</button>` : tag("Read only")}</div>
 ${template(page)}<p class="small mobilefoot">Fictional records only</p></div></main>`;
  $("#section").onchange = (e) => {
    page = e.target.value;
    render();
  };
  if (page === "overview") overview();
  else {
    $("tbody").innerHTML = state[page].map((r) => row(cells(r))).join("");
    $(".search input").oninput = (e) => filterRows(e.target);
    filterRows($(".search input"));
  }
}
function row(fields) {
  return (
    "<tr data-record>" +
    fields.map((v) => "<td>" + v + "</td>").join("") +
    "</tr>"
  );
}
function cells(r) {
  const id = r.id;
  switch (page) {
    case "patients":
      return [
        patientName(id),
        "P" + String(id).padStart(4, "0"),
        r.age,
        esc(r.phone),
        current().some((a) => a.patient_id === id)
          ? tag("Admitted")
          : "Outpatient",
        btn("history", id, "View"),
      ];
    case "admissions":
      return [
        patientName(r.patient_id),
        r.bed,
        esc(r.reason),
        date(r.admitted),
        r.discharged ? date(r.discharged) : "—",
        r.active
          ? state.role === "Visitor"
            ? tag("Admitted")
            : btn("discharge", id, "Discharge")
          : "Discharged",
      ];
    case "visits":
      return [
        patientName(r.patient_id),
        esc(person(r.staff_id, "staff")),
        date(r.slot_time) + " · " + r.slot_time.slice(11, 16),
        r.status === "Scheduled"
          ? state.role === "Visitor"
            ? tag("Scheduled")
            : btn("complete", id, "Mark complete")
          : tag("Completed"),
      ];
    case "staff":
      return [
        `<div class="name">${avatar(r.full_name, id)}${esc(r.full_name)}</div>`,
        esc(r.department),
        esc(r.job),
      ];
    case "bills":
      return [
        patientName(r.patient_id),
        esc(r.description),
        date(r.issued),
        money(r.amount),
        r.paid
          ? tag("Paid")
          : admin()
            ? btn("pay", id, "Mark paid")
            : tag("Pending", "warn"),
      ];
    case "medicines":
      return [
        esc(r.medicine),
        r.quantity,
        date(r.expiry),
        alertFor(r) || tag("In stock"),
        admin() ? btn("stock", id, "Edit stock") : "View only",
      ];
  }
}
function overview() {
  const active = current(),
    remaining = beds.length - active.length;
  const visits = state.visits.filter(
    (v) => v.slot_time.startsWith(day()) && v.status === "Scheduled",
  );
  const bills = state.bills.filter((b) => !b.paid);
  const stats = [
    [
      "Patients",
      state.patients.length,
      "users",
      "patients",
      "Registered patients",
    ],
    [
      "Occupied beds",
      active.length,
      "bed-double",
      "admissions",
      remaining + " beds available",
    ],
    [
      "Appointments",
      visits.length,
      "calendar-days",
      "visits",
      "Scheduled today",
    ],
    [
      "Unpaid bills",
      money(bills.reduce((s, b) => s + Number(b.amount), 0)),
      "receipt-text",
      "bills",
      bills.length + " pending bills",
    ],
  ];
  const find = $("#find-patient");
  find.oninput = () => {
    const query = find.value.trim().toLowerCase();
    const hits = state.patients
      .filter(
        (p) =>
          p.full_name.toLowerCase().includes(query) ||
          ("p" + String(p.id).padStart(4, "0")).includes(query),
      )
      .slice(0, 6);
    $("#matches").innerHTML = query
      ? hits
          .map(
            (p) =>
              `<div class="row hit">${patientName(p.id)}${btn("history", p.id, "View record")}</div>`,
          )
          .join("") || '<p class="empty">No matching patients.</p>'
      : "";
  };
  $("#stats").innerHTML = stats
    .map(
      ([label, val, i, key, sub], idx) =>
        `<button class="card stat" data-page="${key}"><span class="tile c${[0, 3, 1, 2][idx]}">${icon(i)}</span><span>${label}</span><strong>${val}</strong><small>${sub}</small></button>`,
    )
    .join("");
  $("#wards").innerHTML = Array.from("ABC", (ward) => {
    const used = active.filter((a) => a.bed[0] === ward).map((a) => a.bed);
    return `<div class="ward"><b>Ward ${ward}</b><div class="beds">${beds
      .filter((b) => b[0] === ward)
      .map(
        (b) =>
          `<span title="${b} · ${used.includes(b) ? "Occupied" : "Available"}" class="${used.includes(b) ? "occupied" : ""}"></span>`,
      )
      .join("")}</div><b>${used.length} / 8</b></div>`;
  }).join("");
  $("#alerts").innerHTML =
    state.medicines
      .filter(alertFor)
      .slice(0, 3)
      .map(
        (m) =>
          `<div class="row alert"><span>${esc(m.medicine)}</span>${alertFor(m)}</div>`,
      )
      .join("") || '<p class="empty">No inventory alerts.</p>';
  $("#latest").innerHTML = state.admissions.length
    ? `<div class="scroll"><table><thead><tr><th>Patient</th><th>Ward / Bed</th><th>Reason</th><th>Date admitted</th><th>Status</th></tr></thead><tbody>${state.admissions
        .slice(0, 5)
        .map((a) =>
          row([
            patientName(a.patient_id),
            a.bed[0] + " / " + a.bed.slice(1),
            esc(a.reason),
            date(a.admitted),
            a.active ? tag("Admitted") : "Discharged",
          ]),
        )
        .join("")}</tbody></table></div>`
    : '<p class="empty">No admissions yet.</p>';
}
function newRecord(key, id) {
  const patients = state.patients.filter(
    (p) => key !== "admit" || !current().some((a) => a.patient_id === p.id),
  );
  const free = beds.filter((b) => !current().some((a) => a.bed === b));
  if (["bill", "admit", "visit"].includes(key) && !patients.length) {
    show(
      "Register a patient",
      '<p>No eligible patients. Register a patient before continuing.</p><br><button class="primary" data-new="patient">Register patient</button>',
    );
    return;
  }
  if (key === "admit" && !free.length) {
    notify("All beds are occupied.");
    return;
  }
  if (key === "visit" && !state.staff.length) {
    notify("An admin must add a staff member first.");
    return;
  }
  const title =
    Object.values(sections).find((s) => s[2] === key)?.[3] || "Edit stock";
  show(title, template(key + "-form"));
  const options = (list) =>
    list
      .map(
        (p) =>
          `<option value="${p.id}">${esc(p.full_name)} · #${p.id}</option>`,
      )
      .join("");
  const f = modal.querySelector("form").elements;
  if (f.patient) f.patient.innerHTML = options(patients);
  if (f.staff) f.staff.innerHTML = options(state.staff);
  if (f.bed)
    f.bed.innerHTML = free.map((b) => "<option>" + b + "</option>").join("");
  if (key === "stock") {
    f.namedItem("id").value = id;
    f.quantity.value = state.medicines.find((m) => m.id == id).quantity;
  }
}
function clickAction(b) {
  const { new: key, do: action, id } = b.dataset;

  if (key) {
    newRecord(key);
    if (b.dataset.patient && modal.querySelector("select[name=patient]"))
      modal.querySelector("select[name=patient]").value = b.dataset.patient;
  }
  if (action === "stock") newRecord("stock", id);
  if (action === "history") {
    const stays = state.admissions.filter((a) => a.patient_id == id);
    const patientBills = state.bills.filter((b) => b.patient_id == id);
    const charges = patientBills
      .map(
        (b) =>
          `<div class="row item"><span>${esc(b.description)}</span><b>${money(b.amount)} · ${b.paid ? "Paid" : "Pending"}</b></div>`,
      )
      .join("");
    const start =
      state.role !== "Visitor" && !stays.some((a) => a.active)
        ? `<button class="primary" data-new="admit" data-patient="${id}">Admit this patient</button>`
        : "";
    show(
      person(id),
      "<h3>Admission history</h3>" +
        (stays
          .map(
            (a) =>
              `<p>${date(a.admitted)} · ${a.bed} · ${esc(a.reason)}<br>${a.active ? "Currently admitted" : "Discharged " + date(a.discharged)}</p>`,
          )
          .join("<hr>") || "<p>No admissions.</p>") +
        '<h3 class="subhead">Billing</h3>' +
        (charges || "<p>No bills issued.</p>") +
        start,
    );
  }
  if (["discharge", "complete", "pay"].includes(action)) {
    const group = { discharge: "admissions", complete: "visits", pay: "bills" }[
      action
    ];
    const r = state[group].find((x) => x.id == id);
    const label = {
      discharge: "Discharge patient",
      complete: "Complete appointment",
      pay: "Mark bill paid",
    }[action];
    show(
      label,
      `<form data-action="${action}"><input type="hidden" name="id" value="${id}"><p>${esc(person(r.patient_id))} · ${esc(r.bed || r.slot_time || money(r.amount))}</p><button class="primary">Confirm</button></form>`,
    );
  }
}
function submitForm(action, values) {
  run(action, values, action === "login" ? "Signed in" : "Record saved");
}
run("session");
