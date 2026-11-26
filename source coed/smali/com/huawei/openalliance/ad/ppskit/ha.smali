###### Class com.huawei.openalliance.ad.ppskit.ha (com.huawei.openalliance.ad.ppskit.ha)
.class public Lcom/huawei/openalliance/ad/ppskit/ha;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportFeedbackEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptFeedbackEvt"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 9

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    if-nez p4, :cond_e

    return-void

    :cond_e
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->x()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p1

    const/4 p2, 0x1

    :try_start_17
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    const/4 v2, 0x2

    if-ne v2, p3, :cond_28

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->M()Ljava/util/List;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ve;->b(Ljava/util/List;)V

    goto :goto_50

    :catchall_26
    move-exception p1

    goto :goto_3d

    :cond_28
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-eq p2, p3, :cond_35

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    const/4 v1, 0x3

    if-ne v1, p3, :cond_50

    :cond_35
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->M()Ljava/util/List;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/util/List;)V
    :try_end_3c
    .catchall {:try_start_17 .. :try_end_3c} :catchall_26

    goto :goto_50

    :goto_3d
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "CmdReportFeedbackEvent"

    const-string p3, "error: %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_50
    :goto_50
    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
