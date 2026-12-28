<%@ page pageEncoding="UTF-8" %>
<template id="tpl-admissions">
<section class="card"><div class="row pad wrap"><h2>Admission history</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search admission history" aria-label="Search admission history"></label></div>
   <div class="scroll"><table><thead><tr><th>Patient</th><th>Bed</th><th>Reason</th><th>Admitted</th><th>Discharged</th><th>Status</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
