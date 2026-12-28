<%@ page pageEncoding="UTF-8" %>
<template id="tpl-patient-form">
<form data-action="patient"><label>Full name<input name="name" required maxlength="60" pattern=".*\S.*"></label><label>Age<input name="age" type="number" min="0" max="120" required></label><label>Phone number<input name="phone" inputmode="numeric" required pattern="[0-9]{10}" placeholder="10 digits"></label><button class="primary">Register patient</button></form>
</template>
