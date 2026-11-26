###### Class com.huawei.openalliance.ad.ppskit.hf (com.huawei.openalliance.ad.ppskit.hf)
.class public Lcom/huawei/openalliance/ad/ppskit/hf;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportShowStartEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reportShowStartEvent"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 16

    const/4 v1, 0x0

    new-array v0, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->F()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->B()Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Long;Ljava/lang/Boolean;)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/cv;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/cv;-><init>()V

    const/4 v9, 0x0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    :try_start_27
    invoke-virtual/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/cv;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    return-void

    :catchall_2b
    move-exception v0

    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "CmdReportShowStartEvent"

    const-string p3, "preloadWebView error, %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
