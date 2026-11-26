###### Class com.huawei.openalliance.ad.ppskit.gi (com.huawei.openalliance.ad.ppskit.gi)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/gi;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/gj;


# static fields
.field private static final a:Ljava/lang/String; = "DownloadChecker"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x6

    if-eqz v1, :cond_18

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_17

    return v2

    :cond_17
    return v0

    :cond_18
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_29

    return v2

    :cond_29
    return v0
.end method


# virtual methods
.method public abstract a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
.end method

.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 9

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/gi;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "DownloadChecker"

    if-nez v0, :cond_f

    const-string p1, "not api download"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string p1, "api control hms allowed"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1b
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->aa()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ae;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_34

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->aa()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "cannot get control info by slotId %s"

    invoke-static {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_34
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->C(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    const-string v0, "api control flag:%s"

    invoke-static {v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_56

    if-eq p2, v1, :cond_52

    const/4 p1, 0x2

    if-eq p2, p1, :cond_51

    const-string p1, "invalid apiDownloadFlag value!"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_51
    return v3

    :cond_52
    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/gi;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return v3

    :cond_56
    return v1
.end method
