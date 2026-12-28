<%@ page pageEncoding="UTF-8" %>
<template id="tpl-overview">
<div class="lookup"><label class="search"><svg class="ico"><use href="#i-search"/></svg><input type="search" id="find-patient" placeholder="Find a patient by name or ID" aria-label="Find a patient by name or ID" autocomplete="off"></label><div id="matches"></div></div>
<div class="metrics" id="stats"></div>
 <div class="panels"><section class="card pad">
 <div class="row"><h2>Bed occupancy</h2><button class="link" data-page="admissions">View admissions</button></div>
 <div id="wards"></div><div class="inline legend"><span><i></i>Occupied</span><span><i></i>Available</span></div></section>
 <section class="card pad"><div class="row"><h2>Pharmacy alerts</h2><button class="link" data-page="medicines">View stock</button></div><div id="alerts"></div></section></div>
 <section class="card"><div class="row pad"><h2>Recent admissions</h2><button class="link" data-page="admissions">View all</button></div><div id="latest"></div></section>
</template>
