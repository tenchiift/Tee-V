###### Class com.huawei.hms.ads.hu (com.huawei.hms.ads.hu)
.class public Lcom/huawei/hms/ads/hu;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/hm;


# static fields
.field private static Code:Z


# instance fields
.field private final B:Lcom/huawei/hms/ads/ht;

.field private C:Ljava/lang/Float;

.field private final I:Z

.field private final V:Z

.field private final Z:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.media.VastProperties"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/hu;->Code:Z

    return-void
.end method

.method private constructor <init>(FZLcom/huawei/hms/ads/ht;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/hu;->V:Z

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/hu;->C:Ljava/lang/Float;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/hu;->C:Ljava/lang/Float;

    iput-boolean p2, p0, Lcom/huawei/hms/ads/hu;->I:Z

    iput-object p3, p0, Lcom/huawei/hms/ads/hu;->B:Lcom/huawei/hms/ads/ht;

    iput-object p4, p0, Lcom/huawei/hms/ads/hu;->Z:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-void
.end method

.method private constructor <init>(ZLcom/huawei/hms/ads/ht;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/hu;->V:Z

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/hu;->C:Ljava/lang/Float;

    iput-boolean p1, p0, Lcom/huawei/hms/ads/hu;->I:Z

    iput-object p2, p0, Lcom/huawei/hms/ads/hu;->B:Lcom/huawei/hms/ads/ht;

    iput-object p3, p0, Lcom/huawei/hms/ads/hu;->Z:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-void
.end method

.method public static Code(FZLcom/huawei/hms/ads/ht;)Lcom/huawei/hms/ads/hu;
    .registers 5

    if-eqz p2, :cond_13

    invoke-static {}, Lcom/huawei/hms/ads/hu;->Code()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p2}, Lcom/huawei/hms/ads/ht;->Code(Lcom/huawei/hms/ads/ht;)Lcom/iab/omid/library/huawei/adsession/media/Position;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-static {p0, p1, v0}, Lcom/iab/omid/library/huawei/adsession/media/VastProperties;->createVastPropertiesForSkippableMedia(FZLcom/iab/omid/library/huawei/adsession/media/Position;)Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    new-instance v1, Lcom/huawei/hms/ads/hu;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/huawei/hms/ads/hu;-><init>(FZLcom/huawei/hms/ads/ht;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    return-object v1
.end method

.method public static Code(ZLcom/huawei/hms/ads/ht;)Lcom/huawei/hms/ads/hu;
    .registers 4

    if-eqz p1, :cond_13

    invoke-static {}, Lcom/huawei/hms/ads/hu;->Code()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p1}, Lcom/huawei/hms/ads/ht;->Code(Lcom/huawei/hms/ads/ht;)Lcom/iab/omid/library/huawei/adsession/media/Position;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-static {p0, v0}, Lcom/iab/omid/library/huawei/adsession/media/VastProperties;->createVastPropertiesForNonSkippableMedia(ZLcom/iab/omid/library/huawei/adsession/media/Position;)Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    new-instance v1, Lcom/huawei/hms/ads/hu;

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/hms/ads/hu;-><init>(ZLcom/huawei/hms/ads/ht;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    return-object v1
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/hu;->Code:Z

    return v0
.end method


# virtual methods
.method public B()Lcom/huawei/hms/ads/ht;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hu;->B:Lcom/huawei/hms/ads/ht;

    return-object v0
.end method

.method public C()Lcom/iab/omid/library/huawei/adsession/media/VastProperties;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hu;->Z:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-object v0
.end method

.method public I()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hu;->C:Ljava/lang/Float;

    return-object v0
.end method

.method public V()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/hu;->I:Z

    return v0
.end method
