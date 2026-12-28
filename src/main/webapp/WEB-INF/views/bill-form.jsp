<%@ page pageEncoding="UTF-8" %>
<template id="tpl-bill-form">
<form data-action="bill"><label>Patient<select name="patient" required></select></label><label>Description<input name="description" required maxlength="80"></label><label>Amount (₹)<input type="number" name="amount" required min="0.01" step="0.01" max="99999999.99"></label><button class="primary">Create bill</button></form>
</template>
