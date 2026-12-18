<!--- Fictional local API fixture, for portfolio testing only. GET /claims.cfm?id=101 --->
<cfsetting showdebugoutput="false" enablecfoutputonly="true">
<cfparam name="url.id" default="101">
<cfset claimId = trim(toString(url.id))>
<cfset responseCode = 200>
<cfset responsePayload = {}>
<cfif NOT reFind("^[0-9]{1,4}$", claimId)>
    <cfset responseCode = 400>
    <cfset responsePayload = {error="Invalid ID"}>
<cfelseif claimId EQ "503">
    <cfset responseCode = 503>
    <cfset responsePayload = {error="Temporarily unavailable"}>
<cfelseif claimId EQ "998">
    <!--- Explicit test fixture to demonstrate malformed upstream payload handling. --->
    <cfcontent type="application/json; charset=utf-8" reset="true">
    <cfheader statuscode="200" statustext="OK">
    <cfoutput>{not valid JSON</cfoutput><cfabort>
<cfelseif claimId EQ "101">
    <cfset responsePayload = {id=101,type="Auto",status="Open"}>
<cfelseif claimId EQ "102">
    <cfset responsePayload = {id=102,type="Property",status="Under Review"}>
<cfelse>
    <cfset responseCode = 404>
    <cfset responsePayload = {error="Not found"}>
</cfif>
<cfcontent type="application/json; charset=utf-8" reset="true">
<cfheader statuscode="#responseCode#">
<cfoutput>#serializeJSON(responsePayload)#</cfoutput><cfabort>
