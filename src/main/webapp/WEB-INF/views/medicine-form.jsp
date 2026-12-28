<%@ page pageEncoding="UTF-8" %>
<template id="tpl-medicine-form">
<form data-action="medicine"><label>Medicine and strength<input name="name" required maxlength="60"></label><label>Units in stock<input name="quantity" required type="number" min="0" max="999999"></label><label>Expiry date<input name="expiry" type="date" required></label><button class="primary">Add batch</button></form>
</template>
