<%@ page pageEncoding="UTF-8" %>
<template id="tpl-stock-form">
<form data-action="stock"><input type="hidden" name="id"><label>Units in stock<input name="quantity" required type="number" min="0" max="999999"></label><button class="primary">Update stock</button></form>
</template>
