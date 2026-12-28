<%@ page pageEncoding="UTF-8" %>
<template id="tpl-admit-form">
<form data-action="admit"><label>Patient<select name="patient" required></select></label><label>Available bed<select name="bed" required></select></label><label>Reason<input name="reason" required maxlength="80"></label><button class="primary">Admit patient</button></form>
</template>
