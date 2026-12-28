<%@ page pageEncoding="UTF-8" %>
<template id="tpl-patients">
<section class="card"><div class="row pad wrap"><h2>Patient directory</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search patient directory" aria-label="Search patient directory"></label></div>
   <div class="scroll"><table><thead><tr><th>Name</th><th>Patient ID</th><th>Age</th><th>Phone</th><th>Status</th><th>History</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
