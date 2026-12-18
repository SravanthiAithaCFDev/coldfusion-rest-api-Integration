<cfinclude template="config.cfm">
<cfparam name="url.id" default="101">
<cfset inputID = trim(toString(url.id))>
<cfset errorMessage = "">
<cfset result = {}>
<cfif NOT reFind("^[0-9]{1,4}$", inputID)>
    <cfset errorMessage = "Enter a numeric claim ID of up to four digits.">
<cfelse>
    <cfset clientC = new components.ClaimApiClient()>
    <cfset result = clientC.getClaim(inputID, apiEndpoint)>
</cfif>
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>ColdFusion REST API Portfolio</title><link rel="stylesheet" href="assets/site.css"></head>
<body><main class="wrap">
<header><h1>ColdFusion REST API Integration</h1><p>Sample Claims Lookup using CFML, HTTP, JSON and structured error handling.</p></header>
<form action="index.cfm" method="get"><label for="id">Claim ID</label>
<input id="id" name="id" inputmode="numeric" maxlength="4" value="<cfoutput>#encodeForHTMLAttribute(inputID)#</cfoutput>" required>
<button type="submit">Fetch Claim</button></form>
<p class="hint">Try 101, 102 (success), 999 (not found), 503 (service unavailable), or 998 (invalid JSON).</p>
<cfif len(errorMessage)>
    <p role="alert" class="error"><cfoutput>#encodeForHTML(errorMessage)#</cfoutput></p>
<cfelseif result.success>
    <section class="card"><h2>Claim received</h2>
    <cfoutput><dl>
      <dt>ID</dt><dd>#encodeForHTML(toString(result.data.id))#</dd>
      <dt>Type</dt><dd>#encodeForHTML(result.data.type)#</dd>
      <dt>Status</dt><dd>#encodeForHTML(result.data.status)#</dd>
    </dl></cfoutput></section>
<cfelse><p role="alert" class="error"><cfoutput>Request failed (HTTP #result.httpStatus#): #encodeForHTML(result.message)#</cfoutput></p></cfif>
<p>This is fictitious data; no customer records or credentials are used.</p>
</main></body></html>
