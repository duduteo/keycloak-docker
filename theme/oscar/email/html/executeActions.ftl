<#outputformat "plainText">
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#sep></#items></#list></#if></#assign>
<#assign onlyPassword = requiredActions?? && requiredActions?size == 1 && requiredActions?seq_contains("UPDATE_PASSWORD")>
</#outputformat>
<#import "template.ftl" as layout>
<@layout.emailLayout title=msg("oscarExecuteActionsTitle") preheader=msg("oscarExecuteActionsIntro")>
<@layout.title text=msg("oscarExecuteActionsTitle") />
<p>${msg("oscarExecuteActionsIntro")}</p>
<#if !onlyPassword><p>${msg("oscarExecuteActionsSteps", requiredActionsText)}</p></#if>
<@layout.actionButton url=link text=(onlyPassword?then(msg("oscarExecuteActionsPasswordButton"), msg("oscarExecuteActionsButton"))) fallback=msg("oscarButtonFallback") />
<p>${msg("oscarLinkExpires", linkExpirationFormatter(linkExpiration))}</p>
<p>${msg("oscarExecuteActionsIgnore")}</p>
</@layout.emailLayout>
