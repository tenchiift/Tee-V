###### Class com.huawei.openalliance.ad.ppskit.hh (com.huawei.openalliance.ad.ppskit.hh)
.class public Lcom/huawei/openalliance/ad/ppskit/hh;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportVastVideoProgressMonitor"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptVastProgress"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 9

    const/4 p5, 0x0

    new-array v0, p5, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->x()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, p5

    const-string p5, "CmdReportVastVideoProgressMonitor"

    const-string v2, "report vast video monitor, type: %s"

    invoke-static {p5, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p1

    const-string p2, "firstQuartile"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2b

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ve;->q()V

    return-void

    :cond_2b
    const-string p2, "midpoint"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_37

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ve;->r()V

    return-void

    :cond_37
    const-string p2, "thirdQuartile"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_43

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ve;->s()V

    return-void

    :cond_43
    const-string p2, "start"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4f

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ve;->t()V

    return-void

    :cond_4f
    const-string p2, "complete"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5b

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ve;->u()V

    return-void

    :cond_5b
    const-string p1, "unsupported monitor"

    invoke-static {p5, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
