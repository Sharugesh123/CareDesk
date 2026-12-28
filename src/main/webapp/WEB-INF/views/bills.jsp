<%@ page pageEncoding="UTF-8" %>
<template id="tpl-bills">
<section class="card"><div class="row pad wrap"><h2>Patient bills</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search patient bills" aria-label="Search patient bills"></label></div>
   <div class="scroll"><table><thead><tr><th>Patient</th><th>Description</th><th>Date</th><th>Amount</th><th>Status</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
