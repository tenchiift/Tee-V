###### Class com.huawei.openalliance.ad.ppskit.cv (com.huawei.openalliance.ad.ppskit.cv)
.class public Lcom/huawei/openalliance/ad/ppskit/cv;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "preloadWebView"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Class;

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->t()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move-object v1, p2

    goto :goto_1c

    :cond_1b
    move-object v1, p4

    :goto_1c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->O()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->P()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->N()I

    move-result v5

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tw;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/tw;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/tw;->a()V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
