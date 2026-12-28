<%@ page pageEncoding="UTF-8" %>
<template id="tpl-login">
<section class="entry">
 <div class="intro-panel"><div class="brand"><span class="cross"></span>CareDesk</div>
 <div><span class="kicker">Hospital Management System</span><h1>Patient records in one place.</h1><p>Manage admissions, check bed availability and follow each patient’s stay from arrival to discharge.</p></div>
 <svg class="ribbon" viewBox="0 0 480 240" fill="none" preserveAspectRatio="none" stroke="currentColor" aria-hidden="true"><path d="M-20 140 L100 140 L127 123 L151 150 L185 42 L211 192 L238 114 L256 140 L520 140"/><path d="M-20 143 L100 143 L127 126 L151 153 L185 46 L211 194 L238 117 L256 143 L520 143"/><path d="M-20 146 L100 146 L127 129 L151 156 L185 50 L211 196 L238 120 L256 146 L520 146"/><path d="M-20 149 L100 149 L127 132 L151 159 L185 54 L211 198 L238 123 L256 149 L520 149"/><path d="M-20 152 L100 152 L127 135 L151 162 L185 58 L211 200 L238 126 L256 152 L520 152"/><path d="M-20 155 L100 155 L127 138 L151 165 L185 62 L211 202 L238 129 L256 155 L520 155"/><path d="M-20 158 L100 158 L127 141 L151 168 L185 66 L211 204 L238 132 L256 158 L520 158"/><path d="M-20 161 L100 161 L127 144 L151 171 L185 70 L211 206 L238 135 L256 161 L520 161"/><path d="M-20 164 L100 164 L127 147 L151 174 L185 74 L211 208 L238 138 L256 164 L520 164"/><path d="M-20 167 L100 167 L127 150 L151 177 L185 78 L211 210 L238 141 L256 167 L520 167"/><path d="M-20 170 L100 170 L127 153 L151 180 L185 82 L211 212 L238 144 L256 170 L520 170"/><path d="M-20 173 L100 173 L127 156 L151 183 L185 86 L211 214 L238 147 L256 173 L520 173"/><path d="M-20 176 L100 176 L127 159 L151 186 L185 90 L211 216 L238 150 L256 176 L520 176"/><path d="M-20 179 L100 179 L127 162 L151 189 L185 94 L211 218 L238 153 L256 179 L520 179"/><path d="M-20 182 L100 182 L127 165 L151 192 L185 98 L211 220 L238 156 L256 182 L520 182"/><path d="M-20 185 L100 185 L127 168 L151 195 L185 102 L211 222 L238 159 L256 185 L520 185"/></svg>
 <div class="sample-line"><svg class="ico"><use href="#i-shield-check"/></svg>Fictional patient data only</div>
 </div>
 <section class="signin">
 <h2>Staff sign in</h2>
 <form data-action="login" method="post">
 <label>Username<input name="username" required maxlength="24" autocapitalize="none" autocomplete="username"></label>
 <label>Password<input name="password" type="password" required maxlength="128" autocomplete="current-password"></label>
 <button class="primary">Sign in</button>
 </form><div class="error" role="alert"></div>
 <div class="or">or</div>
 <button class="secondary" data-visitor>View sample records</button>
 <small>Read-only demo · No account needed</small>
 </section></section></template>