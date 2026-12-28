<%@ page pageEncoding="UTF-8" %>
<template id="tpl-visits">
<section class="card"><div class="row pad wrap"><h2>Appointments</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search appointments" aria-label="Search appointments"></label></div>
   <div class="scroll"><table><thead><tr><th>Patient</th><th>Clinician</th><th>Date and time (IST)</th><th>Status</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
