###### Class com.huawei.openalliance.ad.ppskit.qj (com.huawei.openalliance.ad.ppskit.qj)
.class public Lcom/huawei/openalliance/ad/ppskit/qj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field private static a:Z = false

.field private static final b:Ljava/lang/String; = "AdSessionConfiguration"


# instance fields
.field private c:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSessionConfiguration"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qj;->a:Z

    return-void
.end method

.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/qm;Lcom/huawei/openalliance/ad/ppskit/qr;Lcom/huawei/openalliance/ad/ppskit/qs;Lcom/huawei/openalliance/ad/ppskit/qs;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qj;->c:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qm;->a()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qr;->a()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qs;->a()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/qm;->a(Lcom/huawei/openalliance/ad/ppskit/qm;)Lcom/iab/omid/library/huawei/adsession/CreativeType;

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/qr;->a(Lcom/huawei/openalliance/ad/ppskit/qr;)Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    move-result-object p2

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/qs;->a(Lcom/huawei/openalliance/ad/ppskit/qs;)Lcom/iab/omid/library/huawei/adsession/Owner;

    move-result-object p3

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/qs;->a(Lcom/huawei/openalliance/ad/ppskit/qs;)Lcom/iab/omid/library/huawei/adsession/Owner;

    move-result-object p4

    invoke-static {p1, p2, p3, p4, p5}, Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;->createAdSessionConfiguration(Lcom/iab/omid/library/huawei/adsession/CreativeType;Lcom/iab/omid/library/huawei/adsession/ImpressionType;Lcom/iab/omid/library/huawei/adsession/Owner;Lcom/iab/omid/library/huawei/adsession/Owner;Z)Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qj;->c:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    :cond_2e
    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/qm;Lcom/huawei/openalliance/ad/ppskit/qr;Lcom/huawei/openalliance/ad/ppskit/qs;Lcom/huawei/openalliance/ad/ppskit/qs;Z)Lcom/huawei/openalliance/ad/ppskit/qj;
    .registers 12

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qj;->a:Z

    if-eqz v0, :cond_f

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qj;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/qj;-><init>(Lcom/huawei/openalliance/ad/ppskit/qm;Lcom/huawei/openalliance/ad/ppskit/qr;Lcom/huawei/openalliance/ad/ppskit/qs;Lcom/huawei/openalliance/ad/ppskit/qs;Z)V

    return-object v1

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qj;->a:Z

    return v0
.end method


# virtual methods
.method public b()Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qj;->c:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    return-object v0
.end method
