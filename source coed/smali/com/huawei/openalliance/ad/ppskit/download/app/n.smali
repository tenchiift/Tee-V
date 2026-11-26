###### Class com.huawei.openalliance.ad.ppskit.download.app.n (com.huawei.openalliance.ad.ppskit.download.app.n)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/n;
.super Lcom/huawei/openalliance/ad/ppskit/download/app/h;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
