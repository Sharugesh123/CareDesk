<%@ page pageEncoding="UTF-8" %>
<template id="tpl-staff-form">
<form data-action="staff"><label>Full name<input name="name" required maxlength="60" pattern=".*\S.*"></label><label>Department<input name="department" required maxlength="60"></label><label>Job title<input name="job" required maxlength="60"></label><button class="primary">Add staff member</button></form>
</template>
