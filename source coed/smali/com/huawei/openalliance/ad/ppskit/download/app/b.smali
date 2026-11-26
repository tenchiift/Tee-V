###### Class com.huawei.openalliance.ad.ppskit.download.app.b (com.huawei.openalliance.ad.ppskit.download.app.b)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/b;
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

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIntentUri()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->k(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
