###### Class com.huawei.openalliance.ad.ppskit.utils.bm (com.huawei.openalliance.ad.ppskit.utils.bm)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bm;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "InstallAuthorUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_31

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->A(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->e(Ljava/lang/String;)Z

    move-result v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->K(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/di;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    const/4 p1, 0x3

    if-le v2, p1, :cond_29

    if-nez v1, :cond_29

    return v0

    :cond_29
    invoke-static {v2, v3, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(IIZ)I

    move-result p0

    if-lez p0, :cond_31

    const/4 p0, 0x1

    return p0

    :cond_31
    return v0
.end method

.method public static b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Landroid/content/Context;)Z
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->B(Ljava/lang/String;)Z

    move-result v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1b

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object p0

    :goto_1f
    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_40

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_40

    new-array p1, v2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, p1, v1

    const-string p0, "InstallAuthorUtil"

    const-string v3, "app is backGround, caller:%s"

    invoke-static {p0, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_3f

    return v2

    :cond_3f
    return v1

    :cond_40
    return v2
.end method
