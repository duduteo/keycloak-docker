<#import "template.ftl" as layout>
<@layout.emailLayout title=msg("oscarPasswordResetTitle") preheader=msg("oscarPasswordResetIntro")>
<@layout.title text=msg("oscarPasswordResetTitle") />
<p>${msg("oscarPasswordResetIntro")}</p>
<@layout.actionButton url=link text=msg("oscarPasswordResetButton") fallback=msg("oscarButtonFallback") />
<p>${msg("oscarLinkExpires", linkExpirationFormatter(linkExpiration))}</p>
<p>${msg("oscarPasswordResetIgnore")}</p>
</@layout.emailLayout>
