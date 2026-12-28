<%@ page pageEncoding="UTF-8" %>
<template id="tpl-visit-form">
<form data-action="visit"><label>Patient<select name="patient" required></select></label><label>Clinician<select name="staff" required></select></label><label>Date and time (IST)<input name="time" type="datetime-local" required></label><button class="primary">Book appointment</button></form>
</template>
