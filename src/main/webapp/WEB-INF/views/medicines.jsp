<%@ page pageEncoding="UTF-8" %>
<template id="tpl-medicines">
<section class="card"><div class="row pad wrap"><h2>Medicine inventory</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search medicine inventory" aria-label="Search medicine inventory"></label></div>
   <div class="scroll"><table><thead><tr><th>Medicine</th><th>Units</th><th>Expiry date</th><th>Status</th><th>Stock</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
