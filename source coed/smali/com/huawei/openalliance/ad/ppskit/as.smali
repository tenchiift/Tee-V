###### Class com.huawei.openalliance.ad.ppskit.as (com.huawei.openalliance.ad.ppskit.as)
.class public Lcom/huawei/openalliance/ad/ppskit/as;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DyLoaderAnalysisUtil"

.field private static final b:Ljava/lang/String; = "ppskit"

.field private static c:Lcom/huawei/openalliance/ad/ppskit/as$a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/as;->c:Lcom/huawei/openalliance/ad/ppskit/as$a;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/as$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/as$a;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/as;->c:Lcom/huawei/openalliance/ad/ppskit/as$a;

    :cond_b
    invoke-static {}, Lcom/huawei/hms/ads/analysis/DynamicLoaderAnalysis;->getInstance()Lcom/huawei/hms/ads/analysis/DynamicLoaderAnalysis;

    move-result-object p0

    const-string v0, "ppskit"

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/as;->c:Lcom/huawei/openalliance/ad/ppskit/as$a;

    nop
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "DyLoaderAnalysisUtil"

    const-string v1, "init analysis err: %s"

    invoke-static {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.as.a (com.huawei.openalliance.ad.ppskit.as$a)
.class Lcom/huawei/openalliance/ad/ppskit/as$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/analysis/IDynamicLoaderAnalysis;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onLoaderException(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    const-string v2, ""

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public onLoaderSuccess(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/as$a;->a:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    const-string v2, ""

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method
