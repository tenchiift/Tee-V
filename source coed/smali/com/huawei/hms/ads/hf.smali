###### Class com.huawei.hms.ads.hf (com.huawei.hms.ads.hf)
.class public Lcom/huawei/hms/ads/hf;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/hm;


# static fields
.field private static Code:Z = false

.field private static final V:Ljava/lang/String; = "AdSessionConfiguration"


# instance fields
.field private I:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSessionConfiguration"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/hf;->Code:Z

    return-void
.end method

.method private constructor <init>(Lcom/huawei/hms/ads/hi;Lcom/huawei/hms/ads/hn;Lcom/huawei/hms/ads/ho;Lcom/huawei/hms/ads/ho;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/hf;->I:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    invoke-static {}, Lcom/huawei/hms/ads/hi;->Code()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/hn;->Code()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/ho;->Code()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {p1}, Lcom/huawei/hms/ads/hi;->Code(Lcom/huawei/hms/ads/hi;)Lcom/iab/omid/library/huawei/adsession/CreativeType;

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/hms/ads/hn;->Code(Lcom/huawei/hms/ads/hn;)Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    move-result-object p2

    invoke-static {p3}, Lcom/huawei/hms/ads/ho;->Code(Lcom/huawei/hms/ads/ho;)Lcom/iab/omid/library/huawei/adsession/Owner;

    move-result-object p3

    invoke-static {p4}, Lcom/huawei/hms/ads/ho;->Code(Lcom/huawei/hms/ads/ho;)Lcom/iab/omid/library/huawei/adsession/Owner;

    move-result-object p4

    invoke-static {p1, p2, p3, p4, p5}, Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;->createAdSessionConfiguration(Lcom/iab/omid/library/huawei/adsession/CreativeType;Lcom/iab/omid/library/huawei/adsession/ImpressionType;Lcom/iab/omid/library/huawei/adsession/Owner;Lcom/iab/omid/library/huawei/adsession/Owner;Z)Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/hf;->I:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    :cond_2e
    return-void
.end method

.method public static Code(Lcom/huawei/hms/ads/hi;Lcom/huawei/hms/ads/hn;Lcom/huawei/hms/ads/ho;Lcom/huawei/hms/ads/ho;Z)Lcom/huawei/hms/ads/hf;
    .registers 12

    sget-boolean v0, Lcom/huawei/hms/ads/hf;->Code:Z

    if-eqz v0, :cond_f

    new-instance v1, Lcom/huawei/hms/ads/hf;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/hf;-><init>(Lcom/huawei/hms/ads/hi;Lcom/huawei/hms/ads/hn;Lcom/huawei/hms/ads/ho;Lcom/huawei/hms/ads/ho;Z)V

    return-object v1

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/hf;->Code:Z

    return v0
.end method


# virtual methods
.method public V()Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hf;->I:Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    return-object v0
.end method
