###### Class com.huawei.hms.ads.da (com.huawei.hms.ads.da)
.class public Lcom/huawei/hms/ads/da;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "DyLoaderAnalysisUtil"

.field private static I:Lcom/huawei/hms/ads/da$a; = null

.field private static final V:Ljava/lang/String; = "decouple"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    sget-object v0, Lcom/huawei/hms/ads/da;->I:Lcom/huawei/hms/ads/da$a;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/hms/ads/da$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/da$a;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/huawei/hms/ads/da;->I:Lcom/huawei/hms/ads/da$a;

    :cond_b
    invoke-static {}, Lcom/huawei/hms/ads/analysis/DynamicLoaderAnalysis;->getInstance()Lcom/huawei/hms/ads/analysis/DynamicLoaderAnalysis;

    move-result-object p0

    const-string v0, "decouple"

    sget-object v1, Lcom/huawei/hms/ads/da;->I:Lcom/huawei/hms/ads/da$a;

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

    invoke-static {p0, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.hms.ads.da.a (com.huawei.hms.ads.da$a)
.class Lcom/huawei/hms/ads/da$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/analysis/IDynamicLoaderAnalysis;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/da$a;->Code:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onLoaderException(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/da$a;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->isEnableUserInfo()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/da$a;->Code:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public onLoaderSuccess(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/da$a;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->isEnableUserInfo()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/da$a;->Code:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method
