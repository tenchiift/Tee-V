###### Class com.huawei.openalliance.ad.ppskit.qk (com.huawei.openalliance.ad.ppskit.qk)
.class public Lcom/huawei/openalliance/ad/ppskit/qk;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field private static final a:Ljava/lang/String; = "AdSessionContextWrapper"

.field private static b:Z = false

.field private static final c:Ljava/lang/String; = "Huawei"


# instance fields
.field private d:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSessionContext"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qk;->b:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qk;->d:Landroid/content/Context;

    return-void
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qk;->b:Z

    return v0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/qt;Ljava/lang/String;)Lcom/iab/omid/library/huawei/adsession/AdSessionContext;
    .registers 7

    const-string v0, "com.iab.omid.library.huawei.adsession.Partner"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5b

    const-string v0, "com.iab.omid.library.huawei.adsession.VerificationScriptResource"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5b

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSessionContext"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_5b

    :cond_1a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/qt;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    return-object v1

    :cond_25
    :try_start_25
    const-string v0, "openmeasure/omsdk-v1.js"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/qk;->d:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_2d} :catch_2e

    goto :goto_4b

    :catch_2e
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getNativeAdSession: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AdSessionContextWrapper"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    :goto_4b
    if-nez v0, :cond_4e

    return-object v1

    :cond_4e
    const-string v2, "Huawei"

    const-string v3, "3.4.66.300"

    invoke-static {v2, v3}, Lcom/iab/omid/library/huawei/adsession/Partner;->createPartner(Ljava/lang/String;Ljava/lang/String;)Lcom/iab/omid/library/huawei/adsession/Partner;

    move-result-object v2

    invoke-static {v2, v0, p1, p2, v1}, Lcom/iab/omid/library/huawei/adsession/AdSessionContext;->createNativeAdSessionContext(Lcom/iab/omid/library/huawei/adsession/Partner;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/iab/omid/library/huawei/adsession/AdSessionContext;

    move-result-object p1

    return-object p1

    :cond_5b
    :goto_5b
    return-object v1
.end method
