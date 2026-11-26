###### Class com.unity3d.services.core.extensions.StringExtensionsKt (com.unity3d.services.core.extensions.StringExtensionsKt)
.class public final Lcom/unity3d/services/core/extensions/StringExtensionsKt;
.super Ljava/lang/Object;


# direct methods
.method public static final toUnityMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_10

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_10

    :cond_9
    const-string v0, "[Unity Ads] "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    :goto_10
    const-string p0, "[Unity Ads] Internal error"

    return-object p0
.end method
