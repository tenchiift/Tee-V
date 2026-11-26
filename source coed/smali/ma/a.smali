###### Class ma.a (ma.a)
.class public final Lma/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x9
    .end annotation

    const-string v0, ""

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "UriUtil"

    if-eqz v1, :cond_1d

    sget-object v0, Lla/a;->a:Ljava/util/regex/Pattern;

    const-string v0, "url is null"

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    return-object p0

    :cond_15
    invoke-static {v0}, Lla/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_1d
    :try_start_1d
    invoke-static {p0}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string p0, "url don\'t starts with http or https"

    invoke-static {v2, p0}, Lla/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catch_29
    move-exception p0

    goto :goto_3d

    :cond_2b
    const-string v1, "[\\\\#]"

    const-string v3, "/"

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0
    :try_end_3c
    .catch Ljava/net/MalformedURLException; {:try_start_1d .. :try_end_3c} :catch_29

    return-object p0

    :goto_3d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getHostByURI error  MalformedURLException : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lla/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
