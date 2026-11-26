###### Class com.huawei.openalliance.ad.ppskit.ft (com.huawei.openalliance.ad.ppskit.ft)
.class public Lcom/huawei/openalliance/ad/ppskit/ft;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportSplashAdTagClick"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptSplashAdTagClick"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    const-string v4, ""

    const-string v5, ""

    const-string v2, "145"

    const-string v3, ""

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
