<%@ page pageEncoding="UTF-8" %>
<template id="tpl-staff">
<section class="card"><div class="row pad wrap"><h2>Staff directory</h2>
   <label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" placeholder="Search staff directory" aria-label="Search staff directory"></label></div>
   <div class="scroll"><table><thead><tr><th>Name</th><th>Department</th><th>Role</th></tr></thead><tbody></tbody></table></div>
   <div class="empty" id="no-results" hidden>No matching records.</div></section>
</template>
