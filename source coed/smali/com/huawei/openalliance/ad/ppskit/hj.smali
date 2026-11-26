###### Class com.huawei.openalliance.ad.ppskit.hj (com.huawei.openalliance.ad.ppskit.hj)
.class public Lcom/huawei/openalliance/ad/ppskit/hj;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reportWebClose"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 8

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p1

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->v()I

    move-result p2

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->d()Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    invoke-interface {p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(IJ)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
