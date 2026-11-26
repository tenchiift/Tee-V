###### Class com.huawei.openalliance.ad.ppskit.download.app.h (com.huawei.openalliance.ad.ppskit.download.app.h)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/download/app/h;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AppLauncher"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/h;
    .registers 2

    if-eqz p0, :cond_17

    if-nez p1, :cond_5

    goto :goto_17

    :cond_5
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/download/app/n;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/n;-><init>()V

    return-object p0

    :cond_11
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/download/app/b;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/b;-><init>()V

    return-object p0

    :cond_17
    :goto_17
    const-string p0, "AppLauncher"

    const-string p1, "app launcher create error"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)Z
    .registers 12

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "AppLauncher"

    if-eqz p1, :cond_48

    if-eqz p2, :cond_48

    if-nez p3, :cond_f

    goto :goto_48

    :cond_f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1, p2, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3e

    invoke-static {p1, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_21

    const/4 v5, 0x2

    goto :goto_22

    :cond_21
    const/4 v5, 0x1

    :goto_22
    const-string v6, "intentFail"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p1, p3, v6, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {p0, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-static {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)V

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/i;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return v0

    :cond_38
    const-string p1, "handleClick, openAppMainPage failed"

    :goto_3a
    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_3e
    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/i;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string p2, "intentSuccess"

    const/4 p4, 0x0

    invoke-static {p1, p3, p2, v1, p4}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return v0

    :cond_48
    :goto_48
    const-string p1, "parameters occur error"

    goto :goto_3a
.end method

.method public abstract a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z
.end method

.method public abstract a(Landroid/content/Context;Ljava/lang/String;)Z
.end method
