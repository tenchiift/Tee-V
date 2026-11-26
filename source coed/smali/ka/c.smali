###### Class ka.c (ka.c)
.class public final Lka/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "h"

    sget-object v1, Ld7/j;->d:Landroid/content/Context;

    if-nez v1, :cond_7

    goto :goto_48

    :cond_7
    :try_start_7
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_12
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_12} :catch_15
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_12} :catch_13
    .catchall {:try_start_7 .. :try_end_12} :catchall_17

    return-object p0

    :catch_13
    move-exception p0

    goto :goto_1d

    :catch_15
    move-exception p0

    goto :goto_33

    :catchall_17
    const-string p0, "throwable"

    invoke-static {v0, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_48

    :goto_1d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getVersion: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_48

    :goto_33
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getVersion NameNotFoundException : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_48
    const-string p0, ""

    return-object p0
.end method
