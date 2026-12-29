<#import "template.ftl" as layout>
<@layout.emailLayout title=msg("oscarEmailTestTitle") preheader=msg("oscarEmailTestIntro")>
<@layout.title text=msg("oscarEmailTestTitle") />
<p>${msg("oscarEmailTestIntro")}</p>
</@layout.emailLayout>
