###### Class com.huawei.openalliance.ad.ppskit.hg (com.huawei.openalliance.ad.ppskit.hg)
.class public Lcom/huawei/openalliance/ad/ppskit/hg;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptSoundBtnEvent"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 7

    const/4 p5, 0x0

    new-array p5, p5, [Ljava/lang/Class;

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v0, p5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p1

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->g()Z

    move-result p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Z)V

    return-void
.end method
