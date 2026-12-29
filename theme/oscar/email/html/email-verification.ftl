<#import "template.ftl" as layout>
<@layout.emailLayout title=msg("oscarEmailVerificationTitle") preheader=msg("oscarEmailVerificationIntro")>
<@layout.title text=msg("oscarEmailVerificationTitle") />
<p>${msg("oscarEmailVerificationIntro")}</p>
<@layout.actionButton url=link text=msg("oscarEmailVerificationButton") fallback=msg("oscarButtonFallback") />
<p>${msg("oscarLinkExpires", linkExpirationFormatter(linkExpiration))}</p>
<p>${msg("oscarEmailVerificationIgnore")}</p>
</@layout.emailLayout>
