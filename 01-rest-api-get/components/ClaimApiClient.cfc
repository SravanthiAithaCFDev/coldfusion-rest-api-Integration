<cfcomponent output="false" hint="Server-side consumer of the local sample JSON endpoint.">
<cffunction name="getClaim" access="public" returntype="struct" output="false">
    <cfargument name="claimID" type="string" required="true">
    <cfargument name="endpoint" type="string" required="true">
    <cfset var httpResult = {}>
    <cfset var response = {success=false,httpStatus=0,message="Unexpected response",data={}}>
    <cfset var payload = {}>
    <cfset var code = 0>
    <cftry>
        <cfhttp url="#arguments.endpoint#" method="get" timeout="8" result="httpResult" throwonerror="false" redirect="false">
            <cfhttpparam type="url" name="id" value="#arguments.claimID#">
            <cfhttpparam type="header" name="Accept" value="application/json">
        </cfhttp>
        <cfset code = val(listFirst(httpResult.statusCode, " "))>
        <cfset response.httpStatus = code>
        <cfif code EQ 200>
            <cfif isJSON(httpResult.fileContent)>
                <cfset payload = deserializeJSON(httpResult.fileContent)>
                <cfif isStruct(payload) AND structKeyExists(payload,"id") AND structKeyExists(payload,"type") AND structKeyExists(payload,"status")>
                    <cfset response.success = true>
                    <cfset response.message = "OK">
                    <cfset response.data = payload>
                <cfelse>
                    <cfset response.message = "API response is missing expected fields.">
                </cfif>
            <cfelse>
                <cfset response.message = "API returned invalid JSON.">
            </cfif>
        <cfelseif code EQ 404>
            <cfset response.message = "Claim not found.">
        <cfelseif code EQ 503>
            <cfset response.message = "Service temporarily unavailable.">
        <cfelse>
            <cfset response.message = "API request could not be completed.">
        </cfif>
        <cfcatch type="any">
            <!--- Avoid exposing internal addresses, stack traces or user data. --->
            <cfset response.message = "Could not connect to the local API endpoint.">
        </cfcatch>
    </cftry>
    <cfreturn response>
</cffunction>
</cfcomponent>
